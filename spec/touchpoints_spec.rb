require 'spec_helper'

# Service, department, and government pages are published on Idealville.
# This site keeps the data objects and page components, and does not build the paths.
RSpec.describe 'City pages live on Idealville' do
  ROOT = File.expand_path('..', __dir__)

  it 'does not publish the service, department, or government paths' do
    expect(File).not_to exist(File.join(ROOT, 'services.html'))
    expect(File).not_to exist(File.join(ROOT, 'departments.html'))
    expect(File).not_to exist(File.join(ROOT, 'government.html'))
  end
end
