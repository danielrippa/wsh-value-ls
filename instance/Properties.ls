
  do ->

    { create-error-context } = dependency 'prelude.error.Context'
    { create-instance } = dependency 'value.Instance'
    { type-descriptor } = dependency 'prelude.reflection.TypeDescriptor'

    { argtype } = create-error-context 'value.instance.Properties'

    create-properties = (property-descriptors) ->

      argtype '[ *:String ]' {property-descriptors}

      member-descriptors = {}

      for property-descriptor in property-descriptors

        do () ->

