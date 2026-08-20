"""
AXI UVM Regression Utility

This educational script demonstrates a simple regression
automation workflow.

The simulator command may need to be modified depending on
whether you use Questa, VCS, Xcelium, or another simulator.
"""

import subprocess
import os


SEEDS = [
    101,
    202,
    303,
    404,
    505
]


def run_test(seed):
    """
    Execute one simulation using the supplied random seed.
    """

    print()
    print("=" * 60)
    print(f"Running AXI UVM regression seed: {seed}")
    print("=" * 60)


    log_file = f"regression_seed_{seed}.log"


    # Example Questa simulation command.
    #
    # Modify this command for your local simulator setup.
    command = [
        "vsim",
        "-c",
        "tb_top",
        f"+ntb_random_seed={seed}",
        "-do",
        "run -all; quit -f"
    ]


    try:

        result = subprocess.run(
            command,
            capture_output=True,
            text=True
        )


        output = (
            result.stdout +
            "\n" +
            result.stderr
        )


        with open(
            log_file,
            "w",
            encoding="utf-8"
        ) as file:

            file.write(output)


        # Basic UVM PASS/FAIL detection
        has_uvm_error = (
            "UVM_ERROR :" in output and
            "UVM_ERROR :    0" not in output
        )

        has_uvm_fatal = (
            "UVM_FATAL :" in output and
            "UVM_FATAL :    0" not in output
        )

        has_scoreboard_failure = (
            "READ FAIL" in output
        )


        if (
            result.returncode == 0
            and not has_uvm_error
            and not has_uvm_fatal
            and not has_scoreboard_failure
        ):

            print(
                f"Seed {seed}: PASS"
            )

            return True


        print(
            f"Seed {seed}: FAIL"
        )

        return False


    except FileNotFoundError:

        print()
        print(
            "Simulator command 'vsim' was not found."
        )

        print(
            "Install/configure Questa or modify the "
            "command in regression.py."
        )

        return False


def main():

    passed = 0
    failed = 0


    print()
    print("=" * 60)
    print("AXI UVM REGRESSION START")
    print("=" * 60)


    for seed in SEEDS:

        result = run_test(seed)

        if result:
            passed += 1
        else:
            failed += 1


    print()
    print("=" * 60)
    print("REGRESSION SUMMARY")
    print("=" * 60)

    print(
        f"Total Tests : {len(SEEDS)}"
    )

    print(
        f"Passed      : {passed}"
    )

    print(
        f"Failed      : {failed}"
    )

    print("=" * 60)


    if failed > 0:
        return 1

    return 0


if __name__ == "__main__":
    raise SystemExit(main())