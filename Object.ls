
  do ->

    { create-error-context } = dependency 'prelude.error.Context'

    { argtype } = create-error-context 'value.Object'

    object-member-names = (object) -> [ (member-name) for member-name of (argtype '<Object>' {object}) ]

    id = -> it

    map-object = (object, key-fn = id, value-fn = id) -> { [ (key-fn key, value, object), (value-fn value, key, object) ] for key, value of object }

    {
      object-member-names,
      map-object
    }