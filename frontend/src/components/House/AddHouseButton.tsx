import { BuildingComplexPlus } from "lucide-react";
import { useState } from "react";
import AddHouseModal from "./AddHouseModal";
const AddHouseButton = () => {
	const [openModal, setOpenModal] = useState(false);

	const openForm = () => setOpenModal(true);
	const closeForm = () => setOpenModal(false);

	const finish = () => {
		setOpenModal(false);
	};

	return (
		<>
			<button
				className="inline-flex items-center shrink-0 whitespace-nowrap p-2.5 sm:px-3 sm:py-2 gap-1.5 px-3 py-2 bg-[#0058a3] hover:bg-[#004f93] text-white text-sm font-bold rounded-full transition shadow-xs cursor-pointer"
				type="button"
				onClick={openForm}
				aria-label="Lägg till hus"
			>
				
				<BuildingComplexPlus className="w-4 h-4 sm:w-3.5 sm:h-3.5 shrink-0" />
				<span className="sm:hidden">Hus</span>
				<span className="hidden sm:inline">Lägg till hus</span>
			</button>
			{openModal && <AddHouseModal onClose={closeForm} finish={finish} />}
		</>
	);
};
export default AddHouseButton;
