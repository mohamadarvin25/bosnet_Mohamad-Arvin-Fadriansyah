const employees = [
    { name: 'Andi',  email: 'andi@mail.com',  active: true  },
    { name: 'Budi',  email: 'budi@mail.com',  active: false },
    { name: 'Citra', email: 'citra@mail.com', active: true  },
    // … bisa ratusan data
];

function getActiveNames(empList) {
    const names = [];
    for (let i = 0; i < empList.length; i++) {
        if (empList[i].active == true) {
            names.push(empList[i].name);
        }
    }
    return names;
}

function getActiveEmails(empList) {
    const emails = [];
    for (let i = 0; i < empList.length; i++) {
        if (empList[i].active == true) {
            emails.push(empList[i].email);
        }
    }
    return emails;
}

function getActiveField(empList, field) {
    // TODO 1: Pastikan ’field’ adalah string non-kosong
    //    - Jika bukan, lempar Error("Field harus berupa string non-kosong");

    if (typeof field != 'string' || field.trim() === '' ){
        throw new Error("Harus berupa String non kosong")
    }

    // TODO 2: Pastikan ’empList’ adalah array
    //    - Jika bukan, lempar Error("empList harus berupa array");

    if (!Array.isArray(empList)){
        throw  new Error("empList harus berupa Array")
    }

    // TODO 3: Filter hanya karyawan aktif (emp.active === true)
        return empList.filter(emp =>{
            if(!(field in emp)){
                throw  new Error("g")
            }
            return emp.active === true;
        }).map(emp => emp[field])



    // return empList.filter(emp =>{
    //     if(!(field in emp)){
    //         throw new Error(`Properti "${field}" tidak ditemukan di objek karyawan`);
    //     }
    //     return emp.active === true
    //
    // }).map(emp => emp[field]);


    // TODO 4: Dari hasil filter, pastikan setiap objek memiliki properti ’field’
    //    - Jika tidak, lempar Error(`Properti "${field}" tidak ditemukan`);

    // TODO 5: Map hasilnya menjadi array berisi nilai emp[field]

    // Akhirnya kembalikan array hasil map
}

// Contoh pemakaian
console.log(getActiveField(employees, 'name'));
// → ['Andi', 'Citra']

console.log(getActiveField(employees, 'email'));
// → ['andi@mail.com', 'citra@mail.com']

// Error handling: field tidak ada
// try {
//     console.log(getActiveField(employees, 'phone'));
// } catch (err) {
//     console.error(err.message);
//     // → Properti "phone" tidak ditemukan di objek karyawan
// }

//
// console.log(getActiveNames(employees));   // ['Andi', 'Citra']
// console.log(getActiveEmails(employees));  // ['andi@mail.com', 'citra@mail.com']
