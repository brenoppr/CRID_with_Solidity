const { expect } = require("chai");
const { ethers } = require("hardhat");

describe("CRID Contract", function () {
  let CRID;
  let crid;
  let owner;
  let student1;
  let student2;

  beforeEach(async function () {
    CRID = await ethers.getContractFactory("CRID");
    [owner, student1, student2] = await ethers.getSigners();
    crid = await CRID.deploy();
    await crid.deployed();
  });

  it("Deve definir o deployer como proprietário", async function () {
    expect(await crid.owner()).to.equal(owner.address);
  });

  it("Deve registrar um curso", async function () {
    await expect(crid.connect(student1).register("CS101", "Introdução à Computação", 4))
      .to.emit(crid, "Registrado")
      .withArgs(1, student1.address, "CS101", "Introdução à Computação", 4);

    const regs = await crid.getRegistrations(student1.address);
    expect(regs.length).to.equal(1);
    expect(regs[0].courseCode).to.equal("CS101");
  });

  it("Deve cancelar o registro de um curso", async function () {
    await crid.connect(student1).register("MA101", "Cálculo 1", 3);
    const regsBefore = await crid.getRegistrations(student1.address);
    expect(regsBefore.length).to.equal(1);

    await expect(crid.connect(student1).deregister(1))
      .to.emit(crid, "Cancelado")
      .withArgs(1, student1.address);

    const regsAfter = await crid.getRegistrations(student1.address);
    expect(regsAfter.length).to.equal(0);
  });

  it("Não deve cancelar registro inexistente ou não autorizado", async function () {
    await expect(crid.connect(student1).deregister(1)).to.be.revertedWith("Registro não existe");
    await crid.connect(student1).register("PH101", "Física 1", 3);
    await expect(crid.connect(student2).deregister(1)).to.be.revertedWith("Não é o estudante");
  });
});
