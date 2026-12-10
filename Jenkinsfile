pipeline {
  agent { dockerfile { filename 'Dockerfile'; additionalBuildArgs '--target toolchain' } }
  options { timestamps(); disableConcurrentBuilds() }
  environment {
    ANDROID_HOME = '/opt/android-sdk'
    ANDROID_SDK_ROOT = '/opt/android-sdk'
    ANDROID_NDK_HOME = '/opt/android-sdk/ndk/27.2.12479018'
    CARGO_HOME = '/usr/local/cargo'
  }
  stages {
    stage('Toolchain versions') {
      steps { sh 'flutter --version && rustc --version && cargo --version && go version && sdkmanager --version' }
    }
    stage('Flutter checks') {
      steps { dir('apps/flutter') { sh 'flutter pub get && flutter analyze' } }
    }
    stage('Rust checks') {
      when { expression { fileExists('Cargo.toml') } }
      steps { sh 'cargo test --workspace' }
    }
  }
}
