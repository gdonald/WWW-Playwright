use BDD::Behave;
use PlaywrightSupport;
use WWW::Playwright;

describe 'WWW::Playwright.launch with Chromium arguments', {
  my $net-log-dir;
  my $net-log;

  before-all {
    $net-log-dir = $*TMPDIR.add("www-playwright-net-log-{$*PID}-{now.Rat.nude.join}");
    $net-log-dir.mkdir;

    $net-log = $net-log-dir.add('net.json');

    with-playwright(-> $playwright {
      my $browser = $playwright.launch(args => ["--log-net-log=$net-log"]);

      with-page($browser, -> $page { $page.title });

      $browser.close;
    });
  }

  after-all {
    rm-rf($net-log-dir);
  }

  it 'passes the net log switch so Chromium writes a non-empty net log', {
    expect($net-log.e && $net-log.s > 0).to.be-truthy;
  }
}
