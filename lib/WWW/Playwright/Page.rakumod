use v6.d;

use WWW::Playwright::Sidecar;
use WWW::Playwright::Locator;

unit class WWW::Playwright::Page;

has WWW::Playwright::Sidecar $.sidecar is required;
has Str $.handle is required;

method goto(Str $url --> Int) {
  $.sidecar.call('goto', %( handle => $.handle, :$url )).result;
}

method url(--> Str) {
  $.sidecar.call('url', %( handle => $.handle )).result;
}

method title(--> Str) {
  $.sidecar.call('title', %( handle => $.handle )).result;
}

method locator(Str $selector --> WWW::Playwright::Locator) {
  my $handle = $.sidecar.call('locator', %( handle => $.handle, :$selector )).result;

  WWW::Playwright::Locator.new(:$.sidecar, :$handle);
}

method accept-dialogs(--> Nil) {
  $.sidecar.call('accept-dialogs', %( handle => $.handle )).result;

  Nil;
}

method click-for-popup(WWW::Playwright::Locator $locator --> WWW::Playwright::Page) {
  my $handle = $.sidecar.call('click-for-popup', %(
    handle => $.handle, locator => $locator.handle,
  )).result;

  WWW::Playwright::Page.new(:$.sidecar, :$handle);
}

method screenshot(Str :$path --> Buf) {
  my %params = handle => $.handle;
  %params<path> = $path if $path.defined;

  my @bytes = $.sidecar.call('screenshot', %params).result.list;

  Buf.new(@bytes);
}

method close(--> Nil) {
  $.sidecar.call('close', %( handle => $.handle )).result;

  Nil;
}
