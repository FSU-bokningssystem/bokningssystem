import React, { useState } from "react";
import { Search } from "lucide-react";

export interface RoomSearchPayload {
  houseId: number;
  startTime: string;
  endTime: string | null;
}

interface RoomSearchFormProps {
  houses: { id: number; name: string }[];
  onSearch: (payload: RoomSearchPayload) => void;
  isLoading: boolean;
}

const dateToString = (date: Date) => {
  const pad = (num: number) => num.toString().padStart(2, "0");
  return `${date.getFullYear()}-${pad(date.getMonth() + 1)}-${pad(
    date.getDate(),
  )}T${pad(date.getHours())}:${pad(date.getMinutes())}`;
};

const minDateTime = () => {
  const now = new Date();
  now.setMinutes(Math.ceil(now.getMinutes() / 5) * 5);
  return dateToString(now);
};

const todayDateString = () => {
  const now = new Date();
  const pad = (num: number) => num.toString().padStart(2, "0");
  return `${now.getFullYear()}-${pad(now.getMonth() + 1)}-${pad(now.getDate())}`;
};

const RoomSearchForm = ({ houses, onSearch, isLoading }: RoomSearchFormProps) => {
  const [houseChoice, setHouseChoice] = useState("");
  const [useExactTime, setUseExactTime] = useState(false);
  const [selectedDate, setSelectedDate] = useState(todayDateString());
  const [startTime, setStartTime] = useState(minDateTime());
  const [endTime, setEndTime] = useState("");

  const handleStartTimeChange = (value: string) => {
    setStartTime(value);
    if (!endTime || value >= endTime) {
      setEndTime(value);
    }
  };

  const handleSubmit = (e: React.FormEvent<HTMLFormElement>) => {
    e.preventDefault();
    if (!houseChoice) return;

    if (useExactTime) {
      if (startTime >= endTime) {
        alert("Sluttiden måste vara efter starttiden.");
        return;
      }
      if (startTime < minDateTime()) {
        alert("Starttiden måste vara i framtiden.");
        return;
      }
    }

    onSearch({
      houseId: Number(houseChoice),
      startTime: useExactTime ? startTime : `${selectedDate}T00:00`,
      endTime: useExactTime ? endTime : null,
    });
  };

  return (
    <form
      onSubmit={handleSubmit}
      className="space-y-4 rounded-2xl bg-white p-6 shadow-sm border border-gray-200"
    >
      <div>
        <label
          htmlFor="houseId"
          className="block text-xs font-bold text-gray-700 uppercase mb-1"
        >
          Välj hus
        </label>
        <select
          id="houseId"
          value={houseChoice}
          onChange={(e) => setHouseChoice(e.target.value)}
          required
          className="w-full rounded-lg border border-gray-300 bg-gray-50 px-3.5 py-2 text-sm text-gray-900 focus:border-[#0058a3] focus:ring-[#0058a3]"
        >
          <option value="" disabled>
            -- Välj ett hus --
          </option>
          {houses.map((house) => (
            <option key={house.id} value={house.id}>
              {house.name}
            </option>
          ))}
        </select>
      </div>

      <div className="flex items-center gap-2 pt-1">
        <input
          type="checkbox"
          id="useExactTime"
          checked={useExactTime}
          onChange={(e) => setUseExactTime(e.target.checked)}
          className="h-4 w-4 rounded border-gray-300 text-[#0058a3] focus:ring-[#0058a3]"
        />
        <label
          htmlFor="useExactTime"
          className="text-sm font-medium text-gray-700 cursor-pointer"
        >
          Ange exakt start- och sluttid
        </label>
      </div>

      {!useExactTime ? (
        <div>
          <label
            htmlFor="selectedDate"
            className="block text-xs font-bold text-gray-700 uppercase mb-1"
          >
            Datum
          </label>
          <input
            type="date"
            id="selectedDate"
            className="w-full rounded-lg border border-gray-300 bg-gray-50 px-3.5 py-2 text-sm text-gray-900 focus:border-[#0058a3] focus:ring-[#0058a3]"
            required
            value={selectedDate}
            min={todayDateString()}
            onChange={(e) => setSelectedDate(e.target.value)}
          />
        </div>
      ) : (
        <>
          <div>
            <label
              htmlFor="startTime"
              className="block text-xs font-bold text-gray-700 uppercase mb-1"
            >
              Starttid
            </label>
            <input
              type="datetime-local"
              id="startTime"
              className="w-full rounded-lg border border-gray-300 bg-gray-50 px-3.5 py-2 text-sm text-gray-900 focus:border-[#0058a3] focus:ring-[#0058a3]"
              required
              value={startTime}
              min={minDateTime()}
              step={300}
              onChange={(e) => handleStartTimeChange(e.target.value)}
            />
          </div>

          <div>
            <label
              htmlFor="endTime"
              className="block text-xs font-bold text-gray-700 uppercase mb-1"
            >
              Sluttid
            </label>
            <input
              type="datetime-local"
              id="endTime"
              className="w-full rounded-lg border border-gray-300 bg-gray-50 px-3.5 py-2 text-sm text-gray-900 focus:border-[#0058a3] focus:ring-[#0058a3]"
              required
              value={endTime}
              min={minDateTime()}
              step={300}
              onChange={(e) => setEndTime(e.target.value)}
            />
          </div>
        </>
      )}

      <div className="flex items-center justify-end border-t border-gray-100 pt-4">
        <button
          type="submit"
          disabled={isLoading}
          className="inline-flex items-center gap-1.5 px-5 py-2 text-sm font-bold text-white bg-[#0058a3] hover:bg-[#004f93] disabled:opacity-50 rounded-full transition shadow-xs"
        >
          <Search className="h-4 w-4" />
          Sök lediga rum
        </button>
      </div>
    </form>
  );
};

export default RoomSearchForm;