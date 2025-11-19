
  do ->

    { create-error-context } = dependency 'prelude.error.Context'
    { lower-case, upper-case, camel-case, kebab-case } = dependency 'prelude.String'

    { argtype } = create-error-context 'value.string.Case'

    lower-string = -> arg-type '<String> {it}' |> lower-case

    string-loosely-equals = (one, another) -> (lower-string one) is (lower-string another)

    {
      lower-case, upper-case,
      camel-case, kebab-case,
      string-loosely-equals
    }
