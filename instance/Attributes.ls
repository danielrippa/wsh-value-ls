
  do ->

    { create-error-context } = dependency 'prelude.error.Context'
    { object-member-names } = dependency 'value.Object'

    { value-as-string } = dependency 'prelude.reflection.Value'

    { context } = create-error-context 'value.instance.Attributes'

    create-attribute-type-manager = ->

      { argtype, argerror } = context 'create-attribute-type-manager'

      attribute-types = {} ; disabled-attibutes = {}

      register-attribute-type = (attribute-name, handler) ->

        attribute-types[ argtype '<String>' {attribute-name} ] := argtype '<Function>' {handler}

      enable-attribute-type = (attribute-name) -> delete disabled-attributes[ argtype '<String>' {attribute-name} ]

      disable-attribute-type = (attribute-name) -> disabled-attributes[ argtype '<String>' {attribute-name} ] := yes

      is-attribute-type-enabled = (attribute-name) -> not disabled-attributes[ argtype '<String>' {attribute-name} ]

      apply-attributes = (attribute-names, member-value, member-type, member-name, instance) ->

        # TODO: implement attribute parameters

        return member-value if attribute-names is void

        argtype '[ *:String ]' {attribute-names}

        for attribute-type-name in attribute-names

          attribute-function = attribute-types[ attribute-type-name ]

          throw argerror {attribute-type-name} "not found" if attribute-function is void # TODO: improve error message

          member-value = attribute-function member-value, member-type, member-name, instance

        member-value

      { register-attribute-type, enable-attribute-type, disable-attribute-type, is-attribute-type-enabled, apply-attributes }

    #

    attribute-type-manager = create-attribute-type-manager!

    {
      attribute-type-manager
    }
