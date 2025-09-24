
  do ->

    { create-instance } = dependency 'value.Instance'
    { get-timestamp } = dependency 'value.Date'

    create-identifier = -> "id-#{ get-timestamp! }"

    create-identifiable-behavior = ->

      identifier = create-identifier!

      create-instance do

        id: getter: -> identifier

    {
      create-identifiable-behavior
    }