namespace Kiddoview;

internal static class SchoolDemo
{
    public static DateOnly Today { get; } = new(2026, 12, 7);
    public static TimeOnly Now { get; } = new(9, 22);

    private static readonly SchoolDay Empty = new([], [], []);
    private static readonly Dictionary<DateOnly, SchoolDay> Days = new()
    {
        [Today] = new(
            [new(8, 10, 8, 55, "Dansk"), new(9, 0, 9, 45, "Matematik"), new(10, 5, 10, 50, "Engelsk")],
            [new("Lav opgave 4 og 5", "Matematik · Ugeplan")],
            [new("Aflever biblioteksbogen", "Opslag fra klassen")]),
        [Today.AddDays(1)] = new(
            [new(8, 10, 8, 55, "Dansk"), new(9, 0, 9, 45, "Matematik"), new(10, 5, 10, 50, "Idræt")],
            [new("Læs side 24–27", "Dansk · Ugeplan")],
            [new("Husk gymnastiktøj", "Eksempelbesked · hver tirsdag")]),
        [Today.AddDays(2)] = new([new(8, 10, 8, 55, "Engelsk"), new(9, 0, 9, 45, "Matematik")], [], []),
        [Today.AddDays(3)] = new([new(8, 10, 8, 55, "Dansk"), new(9, 0, 9, 45, "Matematik")], [], []),
        [Today.AddDays(4)] = new([new(8, 10, 8, 55, "Dansk")], [],
            [new("Tur til biblioteket kl. 10.00", "Kalender"), new("Medbring bibliotekskort og madpakke", "Opslag fra klassen")])
    };

    public static SchoolDay GetDay(DateOnly date) => Days.GetValueOrDefault(date, Empty);
}

internal sealed record SchoolDay(Lesson[] Schedule, SchoolNote[] Homework, SchoolNote[] Notices);
public sealed record SchoolNote(string Text, string Source);

internal sealed record Lesson(TimeOnly Start, TimeOnly End, string Subject)
{
    public Lesson(int startHour, int startMinute, int endHour, int endMinute, string subject)
        : this(new TimeOnly(startHour, startMinute), new TimeOnly(endHour, endMinute), subject) { }

    public int ProgressAt(TimeOnly now) =>
        (int)Math.Round(100 * Math.Clamp(
            (now.ToTimeSpan() - Start.ToTimeSpan()) / (End.ToTimeSpan() - Start.ToTimeSpan()), 0, 1));
}
