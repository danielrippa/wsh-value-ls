
  do ->

    { create-error-context } = dependency 'prelude.error.Context'

    { argtype } = create-error-context 'value.Function'

    invoke-function = (fn, args) -> (argtype '<Function>' {fn}).apply null, (argtype '<Array>' {args})

    {
      invoke-function
    }