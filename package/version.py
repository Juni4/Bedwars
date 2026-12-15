class Version:

    def __init__(self, v:str) -> None:
        self.major = 0
        self.minor = 0
        self.patch = 0


        e = v.split(".")
        if len(e) == 1:
            self.major = int(e[0])
            self.minor = 0
            self.patch = 0
        if len(e) == 2:
            self.major = int(e[0])
            self.minor = int(e[1])
            self.patch = 0
        if len(e) == 3:
            self.major = int(e[0])
            self.minor = int(e[1])
            self.patch = int(e[2])



    def toFormat(self) -> int:
        if self >= Version("26.4"):
            return 129
        elif self >= Version("26.3"):
            return 121
        elif self >= Version("26.2"):
            return 107.1
        elif self >= Version("26.1"):
            return 101.1
        elif self >= Version("1.21.11"):
            return 94.1
        elif self >= Version("1.21.9"):
            return 88
        elif self >= Version("1.21.7"):
            return 81
        elif self >= Version("1.21.6"):
            return 80
        elif self >= Version("1.21.5"):
            return 71
        elif self >= Version("1.21.4"):
            return 61
        elif self >= Version("1.21.2"):
            return 57
        elif self >= Version("1.21"):
            return 48
        elif self >= Version("1.20.5"):
            return 41
        elif self >= Version("1.20.3"):
            return 26
        elif self >= Version("1.20.2"):
            return 18
        elif self >= Version("1.20"):
            return 15
        elif self >= Version("1.19.4"):
            return 12
        elif self >= Version("1.19"):
            return 10
        elif self >= Version("1.18.2"):
            return 9
        elif self >= Version("1.18"):
            return 8
        elif self >= Version("1.17"):
            return 7
        elif self >= Version("1.16.2"):
            return 6
        elif self >= Version("1.15"):
            return 5
        elif self >= Version("1.13"):
            return 4
        return 0
            

    def __eq__(self, other) -> bool:
        ema = self.major == other.major
        emi = self.minor == other.minor
        epa = self.patch == other.patch
        return ema and emi and epa

    def __gt__(self, other):
        ema = self.major >= other.major
        emi = self.minor >= other.minor
        epa = self.patch >= other.patch
        gma = self.major > other.major
        gmi = self.minor > other.minor
        gpa = self.patch > other.patch

        return gma or (ema and gmi) or (ema and emi and gpa)

    def __ge__(self, other):
        return self > other or self == other

    def __lt__(self, other):
        ema = self.major <= other.major
        emi = self.minor <= other.minor
        epa = self.patch <= other.patch
        lma = self.major < other.major
        lmi = self.minor < other.minor
        lpa = self.patch < other.patch

        return lma or (ema and lmi) or (ema and emi and lpa)
    
    def __le__(self, other):
        return self < other or self == other


    def __str__(self) -> str:
        return f"{self.major}.{self.minor}.{self.patch}"
