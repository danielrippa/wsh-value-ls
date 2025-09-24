
  do ->

    { create-error-context } = dependency 'prelude.error.Context'
    { array-items-are-unique } = dependency 'value.Array'
    { camel-case } = dependency 'value.string.Case'
    { get-timestamp } = dependency 'value.Date'

    { value-as-string } = dependency 'prelude.reflection.Value'

    { context, argtype, argerror } = create-error-context 'value.instance.Notifier'

    validate-notification-name = (notification-name, notification-names) ->

      argtype '<String>' {notification-name} ; argtype '[ *:String ]' {notification-names}

      is-valid = no

      for existing-notification-name in notification-names

        if existing-notification-name is notification-name

          is-valid = yes ; break

      throw argerror {notification-name} "Invalid notification name '#notification-name'. Valid notification names are: #{ notification-names * ', ' }" \
        unless is-valid

    create-subscription-id = -> "subscription-#{ get-timestamp! }"

    create-subscription = (notification-name, callback, context, subscriptions, subscription-lookup) ->

      id = create-subscription-id!

      enabled = yes ; is-enabled = (-> enabled) ; enable = (-> enabled := yes) ; disable = (-> enabled := no)

      unsubscribe = ->

        delete subscriptions[ notification-name ][id]
        delete subscription-lookup[id]

      subscription = { id, callback, context, is-enabled, enable, disable, unsubscribe }

      subscriptions[ notification-name ][id] = subscription
      subscription-lookup[id] = { notification-name, subscription }

      subscription

    #

    create-notifier = (notification-names) ->

      { argtype, argerror } = context 'create-notifier' ; argtype '[ *:String ]' {notification-names}

      throw argerror {notification-names} "must include at least 1 notification name." \
        unless notification-names.length > 0

      throw argerror {notification-names} "must have unique notification names" \
        unless array-items-are-unique notification-names

      subscriptions = { [ name, {} ] for name in notification-names }
      subscription-lookup = {}

      subscribe = (notification-name, callback, context) ->

        validate-notification-name notification-name, notification-names

        subscription = create-subscription notification-name, callback, context, subscriptions, subscription-lookup

        subscription

      notify = (names, ...notification-args) ->

        for notification-name in names

          validate-notification-name notification-name, notification-names

          notification-subscriptions = subscriptions[ notification-name ]

          for subscription-id, subscription of notification-subscriptions

            if subscription.is-enabled!

              subscription.callback.apply null, notification-args

      unsubscribe-by-id = (subscription-id) ->

        lookup = subscription-lookup[ argtype '<String>' {subscription-id} ]

        if lookup isnt void => lookup.subscription.unsubscribe! ; return yes

        no

      get-subscription-by-id = (subscription-id) ->

        lookup = subscription-lookup[ subscription-id ]

        if lookup isnt void then lookup.subscription else null

      notifications = {}

      for name in notification-names

        notifications[ camel-case name ] = do (notification-name = name) -> (callback, context) -> subscribe notification-name, callback, context

      {
        notifications, notify,
        subscribe, unsubscribe-by-id, get-subscription-by-id
      }

    {
      create-notifier
    }