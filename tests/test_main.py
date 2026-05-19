from main import build_message, main


def test_build_message() -> None:
    assert build_message() == "Hello from phd-ml-engineering-sprint!"


def test_main_prints_message(capsys) -> None:
    main()

    assert capsys.readouterr().out == "Hello from phd-ml-engineering-sprint!\n"
