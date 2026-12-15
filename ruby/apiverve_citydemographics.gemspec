# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "apiverve_citydemographics"
  spec.version       = "1.2.8"
  spec.authors       = ["APIVerve"]
  spec.email         = ["hello@apiverve.com"]

  spec.summary       = "City Demographics API - Ruby Client"
  spec.description   = "City Demographics is a census data API for every US city, town and census-designated place, built on the American Community Survey. Look up a city by name and get population and median household income on every plan; paid plans add age, income, education, housing, employment and race, and details=true adds commute, broadband, health insurance, poverty, language, veterans and housing age."
  spec.homepage      = "https://apiverve.com/marketplace/citydemographics?utm_source=ruby&utm_medium=referral&utm_content=homepage"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = spec.homepage
  spec.metadata["source_code_uri"] = "https://github.com/apiverve/citydemographics-API/tree/main/ruby"
  spec.metadata["changelog_uri"] = "https://apiverve.com/changelog"
  spec.metadata["documentation_uri"] = "https://docs.apiverve.com/ref/citydemographics"

  spec.files = Dir.glob("{lib}/**/*") + %w[README.md LICENSE]
  spec.require_paths = ["lib"]

  spec.add_dependency "faraday", ">= 1.0", "< 3.0"
  spec.add_dependency "faraday-multipart", "~> 1.0"
  spec.add_dependency "json", "~> 2.0"
end
