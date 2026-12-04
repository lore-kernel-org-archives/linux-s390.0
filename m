Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796393682;
	b=JkpIVhJxFVdP+0Aoz5bK7WL0r1TiORsXuXI2jsoULYijm8yZHWhucMwoPiDX8dh95P7H
	 x6turRY8j7F3rQKSC9JaTiBkUNGN+rRTW3Smc3fyPZUehbY6efiJXef71EKce30Whc8cd
	 J8/Z2xmrvo/0a/64WwvXKge53JiweKq5KeBJGCMg+Gllg11ORr8C3nAWk1HFYtF3WMfLb
	 zn8TneT3TfLgFbO8OJdwDwgWAE5WfkP7fgZ2mwCmOOzWy7D8L16Xg5i8KtirDlPelF7dO
	 YGXXTP6POxrFLBzvZQDPcxM7a8CIeMvZ01GtyT/obJUD5NrQz/wDyd3zPwLEWrxU3hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796393682;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-TM-AS-GCONF:X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=WImrbbD+tiCwP90l96WXdR9ayNF0fhlCDdyOKaNSZw8=;
	b=Rer5ojqzX3WKaDM6od6qyTjN4lKO4x0/z+Dm1F+gQYFH+4ItjD/JthxJGcgP3+pbMwHj
	 Px3ZVz0M88P6fxQ/xqRbrBUs5MRGNhEImvkRmmr9HV2jg+Iei3ABK92MEmmrXZcRPm2kN
	 ylQGEwejaJT0WpYdpvKNxcHskJf9kty/xczsYu74jpnDlloT7avVZP25ODnfIZQCBs/tL
	 sWPPXnw/TXAfrIlX/t7Ew9A1QmknPhAln8ni6CD34feQimFvljivUP576N9v52MQMGrGl
	 +EssEJumod20K0ppETCOj+O+wMjVds6Zo2vWkhomy+CxKWCHReSls0Kpa/UjmXtWQ0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GIbw93pb;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCF3B606A337;
	Fri,  4 Dec 2026 14:14:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCF3B606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GIbw93pb
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BYow6367118;
	Fri, 4 Dec 2026 14:14:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=pp1; bh=WImrbbD+tiCwP90l96WXdR9ayNF0
	fhlCDdyOKaNSZw8=; b=GIbw93pbhva9W4tQmA01aEX/Mf77oKP7wpy9NBfwv7PH
	7yTH0IYa25+xNZfoErNYAudaz+czd+oP/lZtYIzPuxAtbHm/Uy4+/02hOmUOlXzM
	TpstqEPRJWlS9IMWQGOOfI/ZeiPwB7RXWzBi7pvE2QthBmC6t6pC5rqAKNStoH2w
	wvmzUFpAkZ2N0fLAoNcvxG+cz9H/1IvgbuU/qu6EnMjGVxKQxA1ihuxPZke+TBpP
	X4yFBn5mzRPh2ga66DqlNtiVGTb0kxBJpyfR91jv5iYrJBiWVvjW05immlmLuCw3
	/NTqzJuPE/sCNKNuR7A1cSKaIS29MxhA4VWRL8NnZA==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgct754-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:14:26 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BJOiG1297671;
	Fri, 4 Dec 2026 14:14:25 GMT
Received: from smtprelay06.dal12v.mail.ibm.com ([172.16.1.8])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jaajskb2w-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:14:25 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay06.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4EEOFj30802644
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 14:14:24 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8881F58061;
	Fri,  4 Dec 2026 14:14:24 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 70DD258060;
	Fri,  4 Dec 2026 14:14:20 +0000 (GMT)
Received: from [127.0.1.1] (unknown [9.87.85.9])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri,  4 Dec 2026 14:14:20 +0000 (GMT)
From: Niklas Schnelle <schnelle@linux.ibm.com>
Subject: [PATCH v6 0/4] PCI: Fix isolated function probing and enable ARI
 for s390
Date: Fri, 04 Dec 2026 15:14:01 +0100
Message-Id: <20261204-ari_no_bus_dev-v6-0-855e75237600@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/23P3WoDIRCG4VsJHteg43+Peh+lLLqOjdDsFm0kJ
 ey914T+kd3D94N5YC6kYslYyePuQgq2XPM89dAPOzIe/PSKNMfeBBhIZkBSX/IwzUM41SFiowo
 CeDBJSK1JP3ovmPL5Bj6/9D7k+jGXz5vf+HX9pgS7pxqnnJqI3Gijk0v49Jan03mfw3E/zkdy5
 Rr8EY7bFQGdsGJM3jnOLKQtQvwQikluVoToRPDS9pec99JsEfKX4AzEipCUUSstIGDkLMQtQv0
 n3IpQnYjOK/RBG4zsnliW5Qt3V/XkvAEAAA==
X-Change-ID: 20240724-ari_no_bus_dev-52b2a27f3466
To: Bjorn Helgaas <bhelgaas@google.com>, Huacai Chen <chenhuacai@kernel.org>,
        Jan Kiszka <jan.kiszka@siemens.com>, Rob Herring <robh@kernel.org>
Cc: Juergen Gross <jgross@suse.com>, Ajay Kaher <ajay.kaher@broadcom.com>,
        Alexey Makhalov <alexey.makhalov@broadcom.com>,
        Broadcom internal kernel review list <bcm-kernel-feedback-list@broadcom.com>,
        Thomas Gleixner <tglx@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bibo Mao <maobibo@loongson.cn>,
        linux-s390 <linux-s390@vger.kernel.org>, loongarch@lists.linux.dev,
        Farhan Ali <alifm@linux.ibm.com>,
        Matthew Rosato <mjrosato@linux.ibm.com>,
        Tianrui Zhao <zhaotianrui@loongson.cn>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Gerd Bayer <gbayer@linux.ibm.com>, linux-s390@vger.kernel.org,
        linux-pci@vger.kernel.org, virtualization@lists.linux.dev,
        x86@kernel.org, Niklas Schnelle <schnelle@linux.ibm.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=openpgp-sha256; l=3385;
 i=schnelle@linux.ibm.com; h=from:subject:message-id;
 bh=rYEPKfSWmVJl3r+HM2ky9o+TdK6L8k0A1gj0LhhOyAw=;
 b=owGbwMvMwCX2Wz534YHOJ2GMp9WSGLKFTu1ij2Ces/NJXpPAj2cO3F9VbhgYrFIvkAzY55iUu
 D/2gcGZjlIWBjEuBlkxRZZFXc5+6wqmmO4J6u+AmcPKBDKEgYtTACYycyHDP3NxvZD/N+rn3ow+
 ZZoQHn5K6Zl4/Z2wSffOfPpwscCvrZCR4f3Oz/N55bfdaCgLPah8XP6lTZKSbQ4by3LeF7eq73/
 VZAIA
X-Developer-Key: i=schnelle@linux.ibm.com; a=openpgp;
 fpr=9DB000B2D2752030A5F72DDCAFE43F15E8C26090
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-ORIG-GUID: x7lBXjzqdxZezphDsDuEbEFbFDh0laxa
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1NiBTYWx0ZWRfX5KPS4zBaOhsm
 3M0WOp7svUoxmWjRZrAAvimFfTfioikCAllEjG3DD2lk4Z4TQvUvfV56wh5NMhB2lwoXExPQeGB
 NgIGXbFomBkrNvR1L2z+YqIj3JXx0lVlvk8HcQn6orDAjCFyF4IsgHrHvgcaU6nKmnhoGwWCgkP
 M69SsSuKlYioDZtkZp3YbHvkXPHAZUMPk9u8Qnqht4SMMBBORTYbo2cIlGB43EzvdObqOikcyhB
 Z/6S4L3+chhGqmcneSPaY3LI1MeDpJdypINCE0tviAeAQuBSdWm+fYCw405uYBOVPuW9lnaoM5Q
 R0cav8/JD0YAlubfBZvuAzFZMwMnOzVU4qiTpLdlF0sSukj4lVduQkiUGTk1Ut9rj4fyCFp8bKs
 wU1vAM36L3sSbLyty2pgp5BM6e/MCjHeCu1Fbmnug89fkIb3nXa+ElcIHBCj4wZ9YryWVRruljx
 17UkTZenFflVeJApM+w==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1NiBTYWx0ZWRfX5aoMukoNPC1t
 1aB1krlYVIUcT5JIkhxjd5t7txABHq9l3Y8ApQadzKrs0Pqx16Z23Ye4ycDzxmFBv0EJsKN5I/9
 fKTjB66fBYIHHRniiIncIZEv8TFkscY=
X-Authority-Analysis: v=2.4 cv=AdkkjHXG c=1 sm=1 tr=0 ts=6b12cac3 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=JbK4PTJI6oI6KIPyxQAA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: s2hk3yK7eoVmZXwPGc8v6c3Y9B6DUHL0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 malwarescore=0
 suspectscore=0 clxscore=1011 impostorscore=0 spamscore=0 phishscore=0
 adultscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040056

Hi Bjorn, Hi Huacai,

This series originally aimed to correctly detect ARI as being used on
s390. I had missed however that this breaks the isolated function
probing because the ARI chain may be broken due to only a subset of the
chain being passed through. So instead of following ARI chains simply
probe all possible functions blindly. On platforms with virtualized
config space accesses this is generally safe and on s390 at least, it is
also fast as config access for non-existent functions gets
short-circuited..

Besides the effect on s390 moving ari_enabled to the bus should also
ensure that VFs on a virtual bus created via virtfn_add_bus() correctly
present ARI as enabled. Sadly, I don't have access to any affected
device to test this.

In v5 it turned out however that this breaks Loongson systems with
hidden functions which must not be touched. So now the first patch
detangles the LoongArch bare metal use case for handling missing
function 0 from the hypervisor use case and drop LoongArch's claim
for the latter.

If LoongArch still requires the hypervisor use-case too we could add
a virtualization check in hypervisor_isolated_pci_functions() and get
the existing behavior on bare metal and blind probing in VMs where it is
safe but so far I could not find evidence that LoongArch actually relies
on the hypervisor use case.

Note on Testing: 
- Tested on a Xeon Sapphire Rapids x86_64 system with both as is and
  with a temporary hack to return true from
  hypervisor_isolated_pci_functions(). 
- Tested on s390 as is and with a temporary disable of the special
  handling of VFs with their parent PF not visible introduced by commit
  25f39d3dcb48 ("s390/pci: Ignore RID for isolated VFs")
- I need help testing on Loongson as I don't have the hardware

Thanks,
Niklas

Signed-off-by: Niklas Schnelle <schnelle@linux.ibm.com>
---
Changes in v6:
- Detangle LoongArch's missing function 0 from the use of
  hypervisor_isolated_pci_functions()
- On s390 don't disable ARI on a bus just because one device
  doesn't have the capability, ARI is always enabled.
- Add a leak fix for jailhouse_paravirt() on non-x86
  found by LLM review.
- Link to v5: https://lore.kernel.org/r/20251029-ari_no_bus_dev-v5-0-d9a5eab67ed0@linux.ibm.com

Changes in v5:
- Rename variables to match "fn" abbreviation
- Add Cc stable
- Rebase on v6.18-rc3
- Link to v4: https://lore.kernel.org/r/20251023-ari_no_bus_dev-v4-0-8482e2ed10bd@linux.ibm.com

---
Niklas Schnelle (4):
      jailhouse: Fix leak of device node in jailhouse_paravirt() on non-x86
      PCI: loongson: Handle missing function 0 explicitly not via isolated functions
      PCI: Fix isolated PCI function probing with ARI and SR-IOV
      PCI: s390: Handle ARI on bus without associated struct pci_dev

 arch/s390/pci/pci_bus.c               |  9 ++++++++-
 drivers/pci/controller/pci-loongson.c | 16 +++++++++++++++
 drivers/pci/pci.c                     |  4 ++--
 drivers/pci/probe.c                   | 38 ++++++++++++++++++++++-------------
 include/linux/hypervisor.h            |  7 +++----
 include/linux/pci.h                   |  5 +++--
 6 files changed, 56 insertions(+), 23 deletions(-)
---
base-commit: b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
change-id: 20240724-ari_no_bus_dev-52b2a27f3466

Best regards,
-- 
Niklas Schnelle

