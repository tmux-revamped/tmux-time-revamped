#!/usr/bin/env bats

# shellcheck source=test/time_helpers.bash
source "${BATS_TEST_DIRNAME:-.}/time_helpers.bash"

notifier_says() {
  quiet notify-send 'printf "%s\n" "$*" >>"'"${FAKE}"'/notices"'
}

notices() {
  cat "${FAKE}/notices" 2>/dev/null || :
}

holds() {
  local current
  current=$(held "$1")
  [[ "${current}" == "$2" ]]
}

@test "alert - at 0, the default, a reached countdown sends nothing and remembers nothing" {
  # Arrange
  linux
  notifier_says
  option countdown_target "2026-10-16 14:00"

  # Act
  reading until

  # Assert
  [[ "${output}" == "now" ]]
  holds notified ""
  run notices
  [[ -z "${output}" ]]
}

@test "alert - one notification when the countdown reaches its target" {
  # Arrange
  linux
  notifier_says
  option notify 1
  option countdown_target "2026-10-16 14:00"

  # Act
  reading until

  # Assert
  holds notified "2026-10-16 14:00"
  run notices
  [[ "${output}" == "-- Countdown done The countdown has reached its target." ]]
}

@test "alert - a countdown whose mark cannot be stored sends nothing" {
  # Arrange
  linux
  notifier_says
  option notify 1
  option countdown_target "2026-10-16 14:00"
  printf '%s\n' "set-option -gq @time_revamped_notified 2026-10-16 14:00" >"${FAKE}/refused"

  # Act
  reading until

  # Assert
  [[ "${output}" == "now" ]]
  run notices
  [[ -z "${output}" ]]
}

@test "alert - the message names the countdown label when one is set" {
  # Arrange
  linux
  notifier_says
  option notify 1
  option countdown_target "2026-10-16 14:00"
  option countdown_label Launch

  # Act
  reading until

  # Assert
  run notices
  [[ "${output}" == "-- Countdown done Launch has reached its target." ]]
}

@test "alert - a label set to off is not named" {
  # Arrange
  linux
  notifier_says
  option notify 1
  option countdown_target "2026-10-16 14:00"
  option countdown_label off

  # Act
  reading until

  # Assert
  run notices
  [[ "${output}" == "-- Countdown done The countdown has reached its target." ]]
}

@test "alert - the same target is notified once however often it is read" {
  # Arrange
  linux
  notifier_says
  option notify 1
  option countdown_target "2026-10-16 14:00"
  reading until

  # Act
  reading until

  # Assert
  holds notified "2026-10-16 14:00"
  run notices
  [[ "${#lines[@]}" -eq 1 ]]
}

@test "alert - the full, medium and compact forms of one tick send one notification" {
  # Arrange
  linux
  notifier_says
  option notify 1
  option countdown_target "2026-10-16 14:00"

  # Act
  lib_run time 'time_revamped_load; time_revamped_publish_forms until'

  # Assert
  run notices
  [[ "${#lines[@]}" -eq 1 ]]
}

@test "alert - a changed target re-arms and notifies again when it is reached" {
  # Arrange
  linux
  notifier_says
  option notify 1
  option countdown_target "2026-10-16 14:00"
  reading until
  option countdown_target "2026-10-16 14:10"

  # Act
  reading until

  # Assert
  holds notified "2026-10-16 14:10"
  run notices
  [[ "${#lines[@]}" -eq 2 ]]
}

@test "alert - a target still ahead sends nothing and remembers nothing" {
  # Arrange
  linux
  notifier_says
  option notify 1
  option countdown_target "2026-10-16 15:00"

  # Act
  reading until

  # Assert
  [[ "${output}" == "30m" ]]
  holds notified ""
  run notices
  [[ -z "${output}" ]]
}

@test "alert - a target that is no date sends nothing" {
  # Arrange
  linux
  notifier_says
  option notify 1
  option countdown_target "soon"

  # Act
  reading until

  # Assert
  [[ -z "${output}" ]]
  holds notified ""
  run notices
  [[ -z "${output}" ]]
}

@test "alert - without a notifier the countdown still prints and the target is remembered" {
  # Arrange
  linux
  option notify 1
  option countdown_target "2026-10-16 14:00"

  # Act
  reading until

  # Assert
  [[ "${output}" == "now" ]]
  holds notified "2026-10-16 14:00"
}
