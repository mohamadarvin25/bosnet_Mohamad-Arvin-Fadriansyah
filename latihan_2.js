const employees = [
    { name: 'Andi', dept: 'HR' },
    { name: 'Budi', dept: 'Engineering' },
    { name: 'Citra', dept: 'HR' },
    { name: 'Dewi', dept: 'Engineering' },
    { name: 'Eka',  dept: 'Marketing' },
    // … bisa banyak data
];

// Versi kurang optimal dengan loop manual
function countByDept(empList) {
    const result = {};
    for (let i = 0; i < empList.length; i++) {
        const d = empList[i].dept;
        if (result[d] === undefined) {
            result[d] = 1;
        } else {
            result[d] = result[d] + 1;
        }
    }
    return result;
}

function countByField(list, field) {
    return list.reduce((acc, item) => {
        const key = item[field];
        acc[key] = (acc[key] || 0) + 1;
        return acc;
    }, {});
}

function countByA(list, field){

    return list.reduce((acc, item) =>{
        const key = item[field];
        acc[key] = (acc[key] || 0) + 1
        return acc;
    }, {});
}

// console.log(countByDept(employees));
console.log(countByA(employees, 'dept'));
// → { HR: 2, Engineering: 2, Marketing: 1 }
