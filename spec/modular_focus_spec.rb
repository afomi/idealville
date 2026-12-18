require 'spec_helper'

# Modular City is the component set. Idealville is the sample city.
# Reads source files, so it does not need a server.
RSpec.describe 'Modular City focus' do
  ROOT = File.expand_path('..', __dir__)

  def source(path)
    File.read(File.join(ROOT, path))
  end

  it 'introduces the site as shared components and points to Idealville' do
    page = source('index.html')

    expect(page).to include('Reusable parts for a city website.')
    expect(page).to include('https://idealville.org/')
    expect(page).to include('See the example')
    expect(page).to include('href="/needs/"')
    expect(page).to include('href="/components/"')
    expect(page).to include('href="/map/#find"')
    expect(page).to include('href="/map/#tell"')
    expect(page).to include('href="/map/#follow"')
    expect(page).to include('href="/map/#record"')
    expect(page).not_to include('href="/idealville/"')
    expect(page).to include('What a component is for')

    header = source('_includes/header.html')
    footer = source('_includes/footer.html')
    expect(header).not_to include('idealville.org')
    expect(header).not_to include('href="/idealville/"')
    expect(footer).to include('href="https://idealville.org/"')
    expect(footer).not_to include('href="/idealville/"')
  end

  it 'publishes a draft component map with the chain' do
    page = source('map/index.html')

    expect(page).to include('permalink: /map/')
    expect(page).to include('Draft')
    expect(page).to include('Shared components')
    expect(page).to include('Idealville')
    expect(page).to include('row_id: find')
    expect(page).to include('row_id: tell')
    expect(page).to include('row_id: follow')
    expect(page).to include('row_id: record')
    expect(page).to include('aria-hidden="true"')
    expect(page).to include('label: Web page')
    expect(page).to include('label: Static host')
    expect(page).to include('Qualtrics')
    expect(page).to include('Medallia')
    expect(page).to include('SurveyMonkey')
    expect(page).to include('Google Forms')
    expect(page).to include('Microsoft Forms')
    expect(page).to include('Other options')
    expect(page).not_to include('Page chrome')
    expect(page).not_to include('Pages host')
    expect(page).to include('so the pages are a commodity.')
    expect(page).not_to include('href="/services"')
    expect(page).not_to include('href="/departments"')
  end

  it 'keeps services, departments, and government as reusable objects, published on Idealville' do
    expect(File).not_to exist(File.join(ROOT, 'services.html'))
    expect(File).not_to exist(File.join(ROOT, 'departments.html'))
    expect(File).not_to exist(File.join(ROOT, 'government.html'))

    config = source('_config.yml')
    expect(config).not_to include("dir: 'services'")
    expect(config).not_to include("dir: 'departments'")

    components = source('components/index.html')
    expect(components).to include('Those needs are common everywhere.')
    expect(components).to include('The pages are a commodity, so a city reuses')
    expect(components).to include('https://idealville.org/services')
    expect(components).to include('https://idealville.org/departments')
    expect(components).to include('https://idealville.org/government')
    expect(components).to include('_data/services.json')
    expect(components).to include('_data/departments.json')
    expect(components).to include('_data/civic.json')
    expect(components).to include('_layouts/service.html')
    expect(components).to include('_layouts/department.html')

    header = source('_includes/header.html')
    footer = source('_includes/footer.html')
    expect(header).not_to include('href="/services"')
    expect(header).not_to include('href="/departments"')
    expect(header).not_to include('href="/government"')
    expect(footer).not_to include('href="/services"')
    expect(footer).not_to include('href="/departments"')
    expect(footer).not_to include('href="/government"')
    expect(footer).to include('https://idealville.org/services')
    expect(footer).to include('https://idealville.org/departments')
    expect(footer).to include('https://idealville.org/government')

    expect(File).to exist(File.join(ROOT, '_data/services.json'))
    expect(File).to exist(File.join(ROOT, '_data/departments.json'))
    expect(File).to exist(File.join(ROOT, '_layouts/service.html'))
    expect(File).to exist(File.join(ROOT, '_layouts/department.html'))
  end

  it 'keeps the header to needs and components' do
    header = source('_includes/header.html')
    footer = source('_includes/footer.html')

    expect(header).to include('href="/needs/"')
    expect(header).to include('User needs')
    expect(source('_config.yml')).to include('docs/gov-as-system.md')
    expect(source('docs/gov-as-system.md')).to include('This is not a page on modularcity.org.')
    expect(header).to include('href="/components/"')
    expect(header).not_to include('href="/map/"')
    expect(header).not_to include('"/calendar')
    expect(header).not_to include('"/meetings')
    expect(header).not_to include('"/311')
    expect(header).not_to include('"/beta')
    expect(header).not_to include('idealville.org')
    expect(header).not_to include('/blog')
    expect(header).not_to include('/login')
    expect(header).not_to include('civic-data.json')

    expect(footer).to include('href="/needs/"')
    expect(footer).to include('href="/components/"')
    expect(footer).not_to include('href="/311/"')
    expect(footer).not_to include('href="/meetings/"')
    expect(footer).not_to include('href="/calendar')
    expect(footer).not_to include('href="/beta')
    expect(footer).not_to include('href="/map/"')
    expect(footer).not_to include('href="/blog"')
    expect(footer).not_to include('href="/login/"')
    expect(footer).not_to include('civic-data.json')

    needs = source('needs/index.html')
    expect(needs).to include('permalink: /needs/')
    expect(needs).to include('What a person is trying to get done')
    expect(needs).to include('I need to')
    expect(needs).to include('https://idealville.org/services/')

    components = source('components/index.html')
    expect(components).to include('Also components')
    expect(components).to include('id="component-map"')
    expect(components).to include('id="component-311"')
    expect(components).to include('id="component-beta"')
    expect(components).to include('not a second website')

    beta = source('beta/index.html')
    expect(beta).to include('A catalog component')
    expect(beta).to include('href="/needs/"')
    expect(beta).to include('not a second website')

    expect(components).to include('id="json-addresses"')
    expect(components).to include('civic-data.json')
    expect(components).to include('A person reads a page.')
    expect(components).to include('id="component-blog"')

    blog = source('blog.html')
    expect(blog).to include('A blog is the list of posts.')
    expect(blog).to include('An author is the byline.')
    expect(blog).to include('https://idealville.org/blog')

    login = source('login/index.html')
    expect(login).to include('This site does not keep accounts.')
    expect(login).to include('https://idealville.org/login/')

    expect(source('_data/authors.json')).to include('sample-author')
    expect(source('_posts/2024-01-15-getting-started-with-your-own-website.md')).to include('tags:')
    expect(source('_posts/2024-02-01-customizing-your-design.md')).to include('sample-author')
  end
end
