# Stateful and Stateless Widgets in Flutter

This project contains practical examples to understand how `StatelessWidget` and `StatefulWidget` work in Flutter.

The goal is to compare immutable UI (without internal state) against reactive UI (with internal state and lifecycle), using small and focused screens.

## Implemented Examples

### Stateless Widget Example

- **MyApp** (`lib/main.dart`)
	- Root widget of the app.
	- Demonstrates a `StatelessWidget` that builds the app structure (`MaterialApp`) without managing local mutable state.
	- Useful to understand when a widget only depends on fixed configuration and does not need `setState`.

### Stateful Widget Examples

- **LoginPage** (`lib/pages/login/login_page.dart`)
	- Manages `_email` and `_password` as mutable state.
	- Uses computed validations (`_isValidEmail` and `_isValidPassword`) to enable/disable the `SEND` button.
	- Demonstrates form interaction and UI rebuilds with `setState` on every input change.

- **CounterPage** (`lib/pages/counter/counter_page.dart`)
	- Receives an initial value and stores it in mutable local state (`counter`).
	- Initializes state in `initState` and updates the counter with `setState` from a `FloatingActionButton`.
	- Demonstrates the basic `StatefulWidget` pattern for dynamic values.

- **HomePage** (`lib/pages/timer/timer_page.dart`)
	- Controls whether `TimerView` is visible (`_showTimer`) and which color it should use (`_color`).
	- Allows selecting colors from a list and toggling child visibility.
	- Demonstrates parent-managed state and how it affects child widgets.

- **TimerView** (`lib/pages/timer/timer_page.dart`)
	- Uses a periodic `Timer` to increment `_time` every second.
	- Implements lifecycle methods:
		- `initState`: starts the timer.
		- `didUpdateWidget`: resets `_time` when the color prop changes.
		- `dispose`: cancels the timer to avoid leaks.
	- Demonstrates advanced state handling and widget lifecycle.

## Resources

- **Udemy Course:** [Flutter desde cero - Darwin Morocho](https://www.udemy.com/course/flutter-desde-cero-darwin-morocho/)
	- Practical Flutter course in Spanish that teaches Flutter fundamentals, widget architecture, and state management through hands-on projects like this one.
