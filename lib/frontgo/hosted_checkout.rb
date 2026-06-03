# frozen_string_literal: true

module Frontgo
  # @see https://docs.frontpayment.no/books/fpgo-connect/page/hosted-checkout
  module HostedCheckout
    # @example Create a hosted checkout payment link
    #   client.create_hosted_checkout({
    #     products: [{ name: "Router", quantity: 1, rate: 4500, tax: 12, amount: 4500 }],
    #     orderSummary: { subTotal: 4017.86, totalTax: 482.14, grandTotal: 4500.00 },
    #     customerDetails: {
    #       type: "private",
    #       name: "Kari Nordmann",
    #       email: "kari@example.com"
    #     },
    #     callback: {
    #       callbackUrl: "https://example.com/callback",
    #       success: "https://example.com/success",
    #       failure: "https://example.com/failure"
    #     }
    #   })
    #   # => response.body.dig("data", "orderUuid")
    #   # => response.body.dig("data", "paymentUrl")
    def create_hosted_checkout(params)
      post "connect/hosted/orders/payment-link/create", params
    end
  end
end
