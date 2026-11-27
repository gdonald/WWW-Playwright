use BDD::Behave;
use PlaywrightSupport;
use WWW::Playwright;

describe 'page popups', {
  my $playwright;
  my $browser;
  my $context;
  my $page;
  my $popup;

  before-all {
    $playwright = WWW::Playwright.start;
    $browser    = $playwright.launch;
  }

  after-all {
    $browser.close;
    $playwright.stop;
  }

  before-each {
    $context = $browser.new-context;
    $page    = $context.new-page;

    $page.goto(fixture-url('popup.html'));

    $popup = $page.click-for-popup($page.locator('#open'));
  }

  after-each {
    $context.close;
  }

  it 'answers the page the link opens', {
    expect($popup.url.ends-with('hello.html')).to.be-truthy;
  }

  it 'answers a popup page that has loaded its title', {
    expect($popup.title).to.eq('Hello');
  }

  it 'leaves the original page on the link page', {
    expect($page.url.ends-with('popup.html')).to.be-truthy;
  }

  it 'finds elements of the opened page through a popup locator', {
    expect($popup.locator('#greeting').text-content).to.eq('Hello, world');
  }
};
