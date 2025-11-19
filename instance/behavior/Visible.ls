
  do ->

    { create-instance } = dependency 'value.Instance'

    create-visibility-state = ->

      create-instance do

        visibility: state: <[ shown hidden ]>, hide: <[ shown hidden ]>, show: <[ hidden shown ]>

    {
      create-visibility-state
    }