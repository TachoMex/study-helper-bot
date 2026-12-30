# frozen_string_literal: true

require 'base64'
require 'json'

# El runtime no activa las gems del layer. El zip las deja en /opt/ruby/gems/<serie>.0.
# kybus-logger 0.2.3 abre application.log al cargarse; /var/task es de solo lectura.
if ENV['AWS_LAMBDA_FUNCTION_NAME']
  ruby_series = "#{RUBY_VERSION.split('.')[0, 2].join('.')}.0"
  Gem.use_paths("/opt/ruby/gems/#{ruby_series}")
  require 'logger'
  class Logger
    class << self
      alias_method :brodha_original_new, :new

      def new(*args, **kwargs)
        args[0] = '/tmp/application.log' if args[0] == 'application.log'
        if kwargs.empty?
          brodha_original_new(*args)
        else
          brodha_original_new(*args, **kwargs)
        end
      end
    end
  end
end

require './main'

# Webhook de Telegram. sqs_job_handler atiende la cola del forker de kybus
# (production-brodha). Las descargas no pasan por ese runner: las consume el
# worker Go en la cola brodha-downloads.

def lambda_handler(event:, context:)
  secret_token = ENV.fetch('SECRET_TOKEN', nil)
  headers = event['headers'] || {}
  header_token = headers['x-telegram-bot-api-secret-token'] || headers['X-Telegram-Bot-Api-Secret-Token']

  unless header_token == secret_token
    return { statusCode: 403, body: JSON.generate('Forbidden') }
  end

  raw_body = event['body'].to_s
  raw_body = Base64.decode64(raw_body) if event['isBase64Encoded']
  body = JSON.parse(raw_body)
  BOT.handle_message(body)
  { statusCode: 200, body: '' }
end

def sqs_job_handler(event:, context:)
  { statusCode: 200, body: '' }
end
