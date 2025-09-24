
  do ->

    { create-error-context } = dependency 'prelude.error.Context'
    { create-regexp: regexp, regexp-flags } = dependency 'prelude.RegExp'

    { argtype } = create-error-context 'value.string.RegExp'

    create-regexp = (expression, regexp-flags) -> regexp (argtype '<String>' {expression}), (argtype '<String>' {regexp-flags})

    {
      regexp-flags, create-regexp
    }