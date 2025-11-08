
  do ->

    { create-error-context } = dependency 'prelude.error.Context'
    { camel-case } = dependency 'prelude.String'

    { argtype } = create-error-context 'value.Object'

    object-member-names = (object) -> [ (member-name) for member-name of (argtype '<Object>' {object}) ]

    id = -> it

    map-object = (object, key-fn = id, value-fn = id) ->
      argtype '<Object>' {object} ; argtype '<Function>' {key-fn} ; argtype '<Function>' {value-fn}
      { [ (key-fn key, value, object), (value-fn value, key, object) ] for key, value of object }

    object-members-as-array = (object, members-fn) ->

      argtype '<Object>' {object} ; argtype '<Function>' {members-fn}
      [ (members-fn key, value, object) for key, value of object ]

    object-from-array = (array) -> { [ item, item ] for item in array }

    {
      object-member-names,
      map-object,
      object-members-as-array,
      object-from-array
    }