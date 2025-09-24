
  do ->

    { create-error-context } = dependency 'prelude.error.Context'
    { object-member-names } = dependency 'value.Object'
    { is-function } = dependency 'prelude.reflection.IsA'

    { value-as-string } = dependency 'prelude.reflection.Value'

    { argtype, argerror } = create-error-context 'value.instance.Composition'

    compose-with = (target-instance, source-tuple) ->

      argtype '<Object>' {target-instance} ; # argtype '[ Object Array|Void ]' {source-tuple}

      [ source-instance, member-names ] = source-tuple

      member-names-were-provided = (argtype '<Array|Void>' {member-names}) isnt void

      unless member-names-were-provided => member-names = object-member-names (argtype '<Object>' {source-instance})

      for member-name in (argtype '[ *:String ]' {member-names})

        member-value = source-instance[ member-name ]

        if member-value isnt void

          target-instance[ member-name ] = if is-function member-value

            do (original-method = member-value) -> -> original-method.apply source-instance, Array.prototype.slice.call(arguments)

          else

            member-value

        else

          if member-names-were-provided

            source-instance-member-names = object-member-names source-instance

            throw argerror {member-name} " is not a valid member name. Available member names are: #{ source-instance-member-names * ', ' }"

      target-instance

    {
      compose-with
    }