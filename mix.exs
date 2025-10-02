defmodule BdzBurritoApp.MixProject do
  use Mix.Project

  def project do
    [
      app: :bdz_burrito_app,
      version: "0.1.0",
      elixir: "~> 1.18",
      start_permanent: Mix.env() == :prod,
      deps: deps(),
      releases: releases()
    ]
  end

  # Run "mix help compile.app" to learn about applications.
  def application do
    [
      extra_applications: [:logger],
      mod: {BdzBurritoApp, []}
    ]
  end

  # Run "mix help deps" to learn about dependencies.
  defp deps do
    [
      {:bdz_burrito_dep, github: "joelpaulkoch/bdz_burrito_dep"},
      {:burrito, github: "joelpaulkoch/burrito", branch: "build_dot_zig"}
    ]
  end

  def releases do
    [
      bdz_burrito_app: [
        steps: [:assemble, &Burrito.wrap/1],
        burrito: [
          targets: [
            macos: [os: :darwin, cpu: :aarch64],
            linux: [os: :linux, cpu: :x86_64],
            linux_aarch64: [os: :linux, cpu: :aarch64]
          ]
        ]
      ]
    ]
  end
end
