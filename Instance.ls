
  do ->

    { attribute-type-manager } = dependency 'value.instance.Attributes'
    { create-error-context } = dependency 'prelude.error.Context'
    { compose-with } = dependency 'value.instance.Composition'
    { create-notifier } = dependency 'value.instance.Notifier'
    { create-state } = dependency 'value.instance.State'
    { camel-case } = dependency 'prelude.String'

    { value-as-string } = dependency 'prelude.reflection.Value'

    { argtype, argerror } = create-error-context 'value.Instance'

    member-kinds = <[ member method notifier getter setter ]>

    #

    apply = (member-descriptor, member-type, name, instance) ->

      attribute-type-manager.apply-attributes member-descriptor.attributes, member-descriptor[ member-type ], member-type, name, instance

    #

    validate-member-descriptor = ->

    validate-method-descriptor = ({ method }) -> argtype '<Function>' {method}

    validate-state-descriptor = ({ state }) ->

      # TODO

    validate-notifier-descriptor = ({ notifier }) -> argtype '[ *:String ]' {notifier}

    validate-accessor-descriptor = ({ getter, setter }) -> argtype '<Function|Void>' {getter} ; argtype '<Function|Void>' {setter}

    #

    create-instance = (member-descriptors) ->

      argtype '<Object>' {member-descriptors}

      instance = {}

      for name, member-descriptor of member-descriptors

        argtype '<Object>' {member-descriptor}

        match member-descriptor

          | (.member isnt void) => instance[ camel-case name ] = member-descriptor.member

          | (.method isnt void) => validate-method-descriptor member-descriptor ; instance[ name ] = apply member-descriptor, 'method', name, instance
          | (.state  isnt void) => validate-state-descriptor  member-descriptor ; [ states, transitions ] = member-descriptor.state ; state-machine = create-state states, transitions, name ;  instance `compose-with` [ state-machine ]

          | (.notifier isnt void) =>

            validate-notifier-descriptor member-descriptor

            notifier = create-notifier member-descriptor.notifier

            instance `compose-with` [ notifier.notifications ]

            instance[ name ] = {} `compose-with` [ notifier, <[ notify subscribe ]> ]

          | (.getter isnt void) or (.setter isnt void) =>

            validate-accessor-descriptor member-descriptor

            do ->

              if member-descriptor.getter isnt void

                getter = apply member-descriptor, 'getter', name, instance
                instance[ camel-case "get-#name" ] = -> getter.call instance

              if member-descriptor.setter isnt void

                setter = apply member-descriptor, 'setter', name, instance
                instance[ camel-case "set-#name" ] = (value) -> setter.call instance, value

          | (.properties isnt void) =>

            validate-properties-descriptor member-descriptor

          else

            throw argerror {member-descriptor} "has an invalid member descriptor type for member '#name'. Valid types are: #{ member-kinds * ', ' }"

      instance

    {
      create-instance
    }