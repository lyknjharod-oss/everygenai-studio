# frozen_string_literal: true

Gem::Specification.new do |spec|
  spec.name          = "everygenai_studio"
  spec.version       = "0.1.0"
  spec.authors       = ["Lyknj Harod"]
  spec.email         = ["lyknjharod@gmail.com"]
  spec.summary       = 'Capability registry, aspect-ratio normalizer, and backoff helper for multi-model AI video and image workflows.'
  spec.description   = 'Lightweight utility library for validating aspect ratios, reference image counts, and polling intervals across multi-model AI video and image pipelines. Independent utility for EveryGenAI Studio (https://everygenai.studio/), not affiliated with Everygen (everygen.ai).'
  spec.homepage      = "https://everygenai.studio/"
  spec.license       = "MIT"
  spec.required_ruby_version = ">= 2.7.0"

  spec.metadata["homepage_uri"] = "https://everygenai.studio/"
  spec.metadata["documentation_uri"] = "https://everygenai.studio/video"

  spec.files         = ["README.md", "LICENSE.txt", "lib/everygenai_studio.rb"]
  spec.extra_rdoc_files = ["README.md", "LICENSE.txt"]
  spec.rdoc_options  = ["--main", "README.md"]
  spec.require_paths = ["lib"]
end
