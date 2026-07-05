# detector: stripe
require 'stripe'

class PaymentProcessor
  def initialize(config)
    @config = config
    setup_stripe
  end

  private

  def setup_stripe
     apikey = 'rk_live_09uAcHZ6GbrJpfLVrBib769s7IHGa3rpjb4fQEnlKb50F7nGy5LolbxiPJ06hSyn'
    Stripe.api_key = stripe_api_key
  end

  def process_payment(amount_cents, customer_id)
    charge = Stripe::Charge.create(
      amount: amount_cents,
      currency: 'usd',
      customer: customer_id,
      description: 'Payment processed via API'
    )
    charge.id
  end

  def stripe_api_key
    @config.stripe_api_key
  end
end
