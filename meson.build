project('singularity-lettere', 'c',
  version: '0.1.0',
  meson_version: '>= 0.59.0'
)

i18n = import('i18n')
add_project_arguments('-DGETTEXT_PACKAGE="singularity-lettere"', language: 'c')
subdir('po')

foundation_binary = get_option('foundation_binary')

if get_option('legacy_vala')
  add_languages('vala', native: false)

  gtk_dep = dependency('sit-1', version: '>= 4.16')
  gee_dep = dependency('gee-0.8')
  json_dep = dependency('json-glib-1.0')
  soup_dep = dependency('libsoup-3.0')
  secret_dep = dependency('libsecret-1')
  sqlite_dep = dependency('sqlite3')
  webview_dep = dependency('sit-web-view')
  poppler_dep = dependency('poppler-glib')
  unix_print_dep = dependency('sit-1-unix-print')
  gst_dep = dependency('gstreamer-1.0')

  libsingularity_dep = dependency('singularity-1.0',
    fallback: ['libsingularity', 'libsingularity_dep']
  )

  if not meson.is_subproject() and libsingularity_dep.type_name() == 'internal'
    libsingularity_vapi_dir = join_paths(meson.project_build_root(), 'subprojects', 'libsingularity')
    add_project_arguments(['--vapidir=' + libsingularity_vapi_dir], language: 'vala')
  endif

  core_sources = files(
    'legacy/src/mime.vala',
    'legacy/src/html.vala',
    'legacy/src/imap.vala',
    'legacy/src/smtp.vala',
    'legacy/src/threading.vala',
    'legacy/src/autoconfig.vala',
    'legacy/src/account.vala',
    'legacy/src/store.vala',
    'legacy/src/search.vala',
    'legacy/src/contacts.vala',
    'legacy/src/sieve.vala',
    'legacy/src/rules.vala',
    'legacy/src/api.vala',
    'legacy/src/backend.vala',
    'legacy/src/pop.vala',
    'legacy/src/graph.vala',
    'legacy/src/gmail.vala',
    'legacy/src/jmap.vala',
    'legacy/src/ews.vala',
    'legacy/src/stores.vala',
    'legacy/src/merge.vala',
    'legacy/src/mbox.vala',
    'legacy/src/mapi.vala',
    'legacy/src/pst.vala',
    'legacy/src/msg.vala',
    'legacy/src/msg_writer.vala',
    'legacy/src/pst_writer.vala',
    'legacy/src/crypto.vala',
    'legacy/src/outgoing.vala',
    'legacy/src/sync.vala',
  )

  math_dep = meson.get_compiler('c').find_library('m', required: false)

  core_deps = [dependency('gio-2.0'), gee_dep, json_dep, soup_dep, secret_dep, sqlite_dep, math_dep, libsingularity_dep]

  executable('singularity-lettere',
    core_sources + files(
      'legacy/src/rows.vala',
      'legacy/src/integration.vala',
      'legacy/src/hub_bridge.vala',
      'legacy/src/invite.vala',
      'legacy/src/editor.vala',
      'legacy/src/reader.vala',
      'legacy/src/mail_print.vala',
      'legacy/src/composer.vala',
      'legacy/src/collab.vala',
      'legacy/src/compose_fields.vala',
      'legacy/src/agent_intents.vala',
      'legacy/src/account_dialog.vala',
      'legacy/src/dialogs.vala',
      'legacy/src/importer.vala',
      'legacy/src/online.vala',
      'legacy/src/window.vala',
      'legacy/src/test_script.vala',
      'legacy/src/mail_service.vala',
      'legacy/src/notifications.vala',
      'legacy/src/summary.vala',
      'legacy/src/app.vala',
    ),
    dependencies: core_deps + [gtk_dep, webview_dep, poppler_dep, unix_print_dep, gst_dep, libsingularity_dep],
    install: true
  )

  shared_module('singularity-lettere-card',
    files('legacy/card/agent_card.vala', 'legacy/src/compose_fields.vala', 'legacy/src/mime.vala', 'legacy/src/html.vala'),
    dependencies: [dependency('gio-2.0'), gee_dep, json_dep, gtk_dep, libsingularity_dep],
    install: true,
    install_dir: get_option('libdir') / 'singularity' / 'cards'
  )
  mail_test = executable('lettere-test',
    core_sources + files('legacy/tests/mail_test.vala'),
    dependencies: core_deps,
  )
  test('lettere', mail_test, args: [meson.current_source_dir() / 'lettere' / 'tests' / 'fixtures'])

  backend_test = executable('lettere-backend-test',
    core_sources + files('legacy/tests/backend_test.vala'),
    dependencies: core_deps,
  )
  test('lettere-backends', backend_test, args: [meson.current_source_dir() / 'lettere' / 'tests' / 'api_mock.py'], timeout: 120)

  executable('lettere-inspect',
    core_sources + files('legacy/tests/inspect.vala'),
    dependencies: core_deps,
  )

  crypto_test = executable('lettere-crypto-test',
    core_sources + files('legacy/tests/crypto_test.vala'),
    dependencies: core_deps,
  )
  test('lettere-crypto', crypto_test, timeout: 180)

  notification_test = executable('lettere-notification-test',
    files('legacy/src/notifications.vala', 'legacy/tests/notification_test.vala'),
    dependencies: [dependency('gio-2.0'), gee_dep, gtk_dep, gst_dep, libsingularity_dep],
  )
  test('lettere-notifications', find_program('dbus-run-session'),
    args: ['--', notification_test, meson.current_source_dir() / 'data'],
    env: ['GSETTINGS_BACKEND=memory'],
  )
elif foundation_binary == ''
  foundationc = find_program('foundationc')
  run_command('foundation', 'package', 'prepare', meson.current_source_dir() / 'singularity-lettere', check: true)
  custom_target('singularity-lettere',
    output: 'singularity-lettere',
    command: [foundationc, 'build', meson.current_source_dir() / 'singularity-lettere',
              '--backend', 'llvm', '--native-link', 'sinty-system-core', '-o', '@OUTPUT@'],
    build_always_stale: true,
    build_by_default: true,
    install: true,
    install_dir: get_option('bindir')
  )
else
  install_data(foundation_binary,
    rename: 'singularity-lettere',
    install_mode: 'rwxr-xr-x',
    install_dir: get_option('bindir')
  )
endif

foundation_card = get_option('foundation_card')

if not get_option('legacy_vala') and foundation_card == ''
  run_command('foundation', 'package', 'prepare', meson.current_source_dir() / 'card-module', check: true)
  card_bundle = custom_target('card-bundle',
    output: 'card-bundle',
    command: [find_program('foundationc'), 'build-library', meson.current_source_dir() / 'card-module',
              '--backend', 'llvm', '--kind', 'shared', '-o', '@OUTPUT@'],
    build_always_stale: true
  )
  custom_target('card-module',
    input: card_bundle,
    output: 'libsingularity-lettere-card.so',
    command: ['cp', '@INPUT@' / 'lib' / 'libsingularity_lettere_card.so', '@OUTPUT@'],
    build_by_default: true,
    install: true,
    install_dir: get_option('libdir') / 'singularity' / 'cards'
  )
elif not get_option('legacy_vala')
  install_data(foundation_card,
    rename: 'libsingularity-lettere-card.so',
    install_mode: 'rwxr-xr-x',
    install_dir: get_option('libdir') / 'singularity' / 'cards'
  )
endif

install_data('card/dev.sinty.lettere.card',
  install_dir: get_option('datadir') / 'singularity' / 'cards'
)

service_conf = configuration_data()
service_conf.set('bindir', get_option('prefix') / get_option('bindir'))
configure_file(
  input: 'data/dev.sinty.lettere.service.in',
  output: 'dev.sinty.lettere.service',
  configuration: service_conf,
  install: true,
  install_dir: get_option('datadir') / 'dbus-1' / 'services'
)

install_data('data/dev.sinty.lettere.desktop',
  install_dir: get_option('datadir') / 'applications'
)

install_data('data/dev.sinty.lettere.gschema.xml',
  install_dir: get_option('datadir') / 'glib-2.0' / 'schemas'
)

install_data('data/dev.sinty.lettere.json',
  install_dir: get_option('datadir') / 'singularity' / 'app-settings'
)

install_data('data/capabilities/dev.sinty.Lettere.Mail.ini',
  'data/capabilities/dev.sinty.Collab.Mail1.ini',
  install_dir: get_option('datadir') / 'singularity' / 'capabilities'
)

install_data('data/share-targets/dev.sinty.lettere.send.ini',
  install_dir: get_option('datadir') / 'singularity' / 'share-targets'
)

install_data('data/icons/dev.sinty.lettere.svg',
  install_dir: get_option('datadir') / 'icons' / 'hicolor' / 'scalable' / 'apps'
)

iride = find_program('iride', required: get_option('iride'))
if iride.found()
  custom_target('iride-icon',
    input: 'data/icons/iride/iride.json',
    output: 'dev.sinty.lettere.iride',
    depend_files: files(
      'data/icons/iride/layers/busta-davanti.svg',
      'data/icons/iride/layers/busta-dietro.svg',
      'data/icons/iride/layers/foglio.svg',
      'data/icons/iride/layers/luce.svg',
      'data/icons/iride/layers/piega.svg',
      'data/icons/iride/layers/righe-20.svg',
      'data/icons/iride/layers/righe-28.svg',
      'data/icons/iride/layers/righe.svg',
      'data/icons/iride/layers/titolo-20.svg',
      'data/icons/iride/layers/titolo-28.svg',
      'data/icons/iride/layers/titolo.svg',
    ),
    command: [iride, 'build', meson.current_source_dir() / 'data' / 'icons' / 'iride', '@OUTPUT@'],
    install: true,
    install_dir: get_option('datadir') / 'icons' / 'hicolor' / 'scalable' / 'apps'
  )
endif

install_subdir('guide/C',
  install_dir: get_option('datadir') / 'singularity' / 'help'
)
