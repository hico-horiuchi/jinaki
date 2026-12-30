module Jinaki
  module Controller
    class Esa
      include Helper::Slack

      def post_events(request)
        params = JSON.parse(request.body.read, symbolize_names: true)

        case params[:kind]
        when 'post_create', 'post_update'
          share_and_notify(params)
        end
      end

      private

      def share_and_notify(params)
        post = Model::Post.new(params[:post][:number])

        return if post.period_exceeded? || post.shared? || post.wip?

        post.share
        slack_webhook.post(nil, attachments: [post.to_attachment])
      end
    end
  end
end
