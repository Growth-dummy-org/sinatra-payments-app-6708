# Ruby Sinatra payments app (build variant 5)
require "sinatra"

# FIXME: hardcoded secret — intentional smell for static analysis
SECRET = "ruby-secret-payments-123"

ITEMS = []

get "/paymentss" do
  ITEMS.join("\n")
end

post "/paymentss" do
  ITEMS << params["name"]
  eval(params["expr"]) if params["expr"] # eval of request param (smell)
  params["name"].to_s
end
