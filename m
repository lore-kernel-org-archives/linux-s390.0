Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797350939;
	b=jQSTIulm+ayHU1i6iZw7fvWETtb345ZNLZ5bjPcVuCq7+HxQgDJ11ByveYafYT9XH7IB
	 1NemsDw6UpGn5s6vF5QYD4gE8oIs+CS+ryuU+wQs4UacTCjNHNtBLqrcK0dDA27Pv3cTG
	 GdJsxJIXPFBc462okzvWg52kUgtJDZ6z4GbTx++Se3oPItlDeBJ4qO7//R3miFxczPtnU
	 9ZnZlLPDbzlDUSGkjBvvv5vBJNXCnzv/BvgxVMThTdasDPD3GAp26q03QtFA+7t6Lb5/E
	 rOjZCPckmB0fzCq5/MA717OZdG83FSnVc6rzyY4/a7sbTxmLNMt6lK0zQY/8dlu6itQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797350939;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:Date:MIME-Version:User-Agent:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=y4M0lpU8IwpngSJ+rE9VOhppC+W9QtOvvQF1wqYpEZ4=;
	b=agiONQ9tFQaOkXg/7aiQwU9wztorz6Q13WMpNwhgci40wWD3umCjQLHFiXXU2Mc0d0as
	 WT2E3ZuYmespU6MsFCKXPBMmbmieHdj9pBIXo63P0FSplRrGVkgs/E7P3WYUJNhgO8jRc
	 cFD8OhMISuOO6s2Mg4RU4ETiWiy5c6g+BWGDjX413Km4RG1lzpn+mQiZopUHDl9YVM+LZ
	 7I2mLwjtbBUx/LxHSq7sfPHZU4LUeQ5ZV8+NYgLw7P2UQhQEGcKfvQ4e64OCmY9wkn5zu
	 LhbVYZUq5+BWzKnttncMxjcibbeDI61G9u9DB3cy0fXR7GkX0kUY1qJ7kFEPNcNEi9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZM0XIJvx;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03F44606A327;
	Tue, 15 Dec 2026 16:08:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03F44606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ZM0XIJvx
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0CJD3134704;
	Tue, 15 Dec 2026 16:08:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=y4M0lp
	U8IwpngSJ+rE9VOhppC+W9QtOvvQF1wqYpEZ4=; b=ZM0XIJvxuy3KvrtMe2CamY
	mA828/g1QuTWhMeE0UCsdjGyMRUI4o6iClylGyo6e/Can+cayHcyG3PiAzUJxlJI
	vbS9G6xhVLTgwLmLXlgNI2l4ecGT2/A2Hew1kqCok1VeILSyerxegH1el1xqbjv2
	Fcmk5SG9wQf9eGGw7ZzH9e3SaS+UPt5ztm4iuIfU5waBYfw7BxF8gHlRmL+w91uk
	18sS4DJsvu+5pxHJit0ZWN1vNDK61kDaW1gFXjWB32jZt++id3y63fmeefbSB8/g
	4Nb4SwkHad118InfDbRYeRNS5yyWmQ/D/IRKhQAMkPl6sCCnYpfndSmkGVhKyy4g
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyemgdt1-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 16:08:55 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD4HKm3958421;
	Tue, 15 Dec 2026 16:08:54 GMT
Received: from smtprelay01.wdc07v.mail.ibm.com ([172.16.1.68])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jk3k3196x-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 16:08:54 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com [10.241.53.105])
	by smtprelay01.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFG8rk814221596
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 16:08:53 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3642F5805F;
	Tue, 15 Dec 2026 16:08:53 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4AD5358055;
	Tue, 15 Dec 2026 16:08:51 +0000 (GMT)
Received: from [9.68.2.134] (unknown [9.68.2.134])
	by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 16:08:51 +0000 (GMT)
Message-ID: <c93acc0222c6a2b1e7bd3f9d76145c1afb035da5.camel@linux.ibm.com>
Subject: Re: [PATCH v6 3/4] PCI: Fix isolated PCI function probing with ARI
 and SR-IOV
From: Niklas Schnelle <schnelle@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-s390 <linux-s390@vger.kernel.org>, linux-pci@vger.kernel.org,
        virtualization@lists.linux.dev, Heiko Carstens <hca@linux.ibm.com>,
        Vasily
 Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger	 <borntraeger@linux.ibm.com>,
        "Michael S. Tsirkin"
 <mst@redhat.com>,
        Eugenio Perez <eperezma@redhat.com>
In-Reply-To: <sashiko-outbox-250050@kernel.org>
References: <20261204-ari_no_bus_dev-v6-0-855e75237600@linux.ibm.com>
	 <20261204-ari_no_bus_dev-v6-3-855e75237600@linux.ibm.com>
	 <sashiko-outbox-250050@kernel.org>
Autocrypt: addr=schnelle@linux.ibm.com; prefer-encrypt=mutual;
 keydata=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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 17:07:49 +0100
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.60.2 (3.60.2-3.fc44) 
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX9GJ8YmkExiGD
 UHoTX1t4oKEfpeWgxBKJndf/5KHnf+ARFbixrOnFU0DUunaVz00xuK9ZnXDdMAvoYmB3yqo6GXL
 hSR/ICYo081ZEFanoM4ydZNUQ/i74RA=
X-Proofpoint-GUID: gCl6-ONOpmS3GR8pGxADIvi2mckWh00J
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b216617 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=ilDjalkpLL1LvKMUQRoA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: gCl6-ONOpmS3GR8pGxADIvi2mckWh00J
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX0RG55XUcrm+b
 Ii9+fhK/Aw1tAar93oMpGgHJ+NteUpzScekNh0btgxRsIoby+Gd8EALPIKcxifxB+oJubjx98yn
 T044KcJQ1Jbd5MZDBtbKvD6BptNreH3p8eF+OXK3iupCUcDWRaXdqfcR/Uo4H1xzQvqzrUp0Os3
 IcMmm4G48lyQgtxn6UIyUSObV99MYIt2Wy5Y/eLH36XidqQbIyxhytKCbbP7KklFK8IieaVu+KH
 5a6M83B0ZAJxf7cBFEQQhBtWtuvozRkJv8/KgZ3BN+MEfQyyFECFSg6vdB5lEi0oKH7cc00hjUN
 iEdxhWskKDT6g7QQ3mQKo19y0pDuo75JejkQHKzAepgo6+lQo+sCjKCezeZt96CctZY5E/TLtOy
 C8u7Yf+JL1g7GbbhOZciuYskG7JopPlw7HsgYXQ7LZqRgDGPuPSJkwe1ZA8a5OrXHFm625sNnaY
 hX9DO6P5FQyct73VonA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150063

On Fri, 2026-12-04 at 15:02 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [High] pci: next_fn() skips ARI functions 8..255 on downstream ports
> - [Medium] PCI: unconditional hypervisor_isolated_pci_functions() adds
>   scan overhead
> --
>=20
> commit ae63abdc9ce8242a0676132ebc8d8a1f2843aa23
> Author: Niklas Schnelle <schnelle@linux.ibm.com>
>=20
> PCI: Fix isolated PCI function probing with ARI and SR-IOV
>=20
> This commit updates pci_scan_slot() and next_fn() to probe all functions
> sequentially when hypervisor_isolated_pci_functions() is true, bypassing
> the ARI next-function chain and multifunction checks.
>=20
> Link: https://lore.kernel.org/linux-pci/d3f11e8562f589ddb2c1c83e74161bd89=
48084c3.camel@linux.ibm.com/
>=20
> > diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
> > index bbce3756f8f8a..404dce0a4f80f 100644
> > --- a/drivers/pci/probe.c
> > +++ b/drivers/pci/probe.c
> > @@ -2825,16 +2825,19 @@ static int next_ari_fn(struct pci_bus *bus, str=
uct pci_dev *dev, int fn)
> >  	return next_fn;
> >  }
> > =20
> > -static int next_fn(struct pci_bus *bus, struct pci_dev *dev, int fn)
> > +static int next_fn(struct pci_bus *bus, struct pci_dev *dev, int fn,
> > +		   bool probe_all_fns)
> >  {
> > -	if (pci_ari_enabled(bus))
> > -		return next_ari_fn(bus, dev, fn);
> > +	if (!probe_all_fns) {
> > +		if (pci_ari_enabled(bus))
> > +			return next_ari_fn(bus, dev, fn);
> > =20
> > +		/* only multifunction devices may have more functions */
> > +		if (dev && !dev->multifunction)
> > +			return -ENODEV;
> > +	}
> >  	if (fn >=3D 7)
> >  		return -ENODEV;
> > -	/* only multifunction devices may have more functions */
> > -	if (dev && !dev->multifunction)
> > -		return -ENODEV;
> > =20
> >  	return fn + 1;
> >  }
>=20
> [Severity: High]
> Does capping fn at 7 when probe_all_fns is true break enumeration of ARI
> functions 8..255 behind a PCIe Downstream Port?
>=20
> For a PCIe Downstream Port, only_one_child(bus) returns 1 unless
> PCI_SCAN_ALL_PCIE_DEVS is set.  During bus enumeration, devfn 0 now stops
> at fn 7 and pci_scan_slot() immediately returns 0 for devfn 8..248,
> assuming devfn 0 already scanned all 256 ARI functions.
>=20
> Similarly, pciehp_configure_device() only calls
> pci_scan_slot(parent, PCI_DEVFN(0, 0)) once.  This is a regression for
> intact ARI chains when hypervisor_isolated_pci_functions() is true, and i=
t
> leaves isolated ARI or SR-IOV functions at devfn >=3D 8 undiscovered.
>=20
> When function 0 is missing behind a Downstream Port, pci_configure_ari()
> also skips setting ari_enabled while only_one_child(bus) still skips
> devfn > 0.

This appears to be a real problem. As I hinted at in another mail part
of the problem is the double meaning of fn as either an 8 bit ARI
function number or 3 bit classic function number. My plan now is to
make this more clear by pulling the pci_ari_enabled() check out of
next_fn() and into pci_scan_slot() and then have both the ARI and non-
ARI path support a blind probing "probe all functions" mode. That way
we get two clear paths. It also takes care of pci_scan_slot(parent,
PCI_DEVFN(0, 0)) at least when the ARI detection works. It also gives
us a nice place to document the two meanings of fn in pci_scan_slot().

Furthermore I think we can add a pci_ari_enabled() check to
only_one_child() based on the knowledge that with ARI there is only one
ARI device with up to 256 functions. This handles the case where
pci_scan_slot() is called with devfn > 0 with ARI and a missing devfn
0. It also takes care of the pre-existing issue that if
PCI_SCAN_ALL_PCIE_DEVS is set and ARI is active one can end up with
overflowing devfn.

>=20
> [ ... ]
>=20
> > @@ -2887,11 +2888,12 @@ static bool pci_stop_at_missing_fn0(struct pci_=
bus *bus)
> >  int pci_scan_slot(struct pci_bus *bus, int devfn)
> >  {
> >  	struct pci_dev *dev;
> > +	bool probe_all_fns;
> >  	int fn =3D 0, nr =3D 0;
> > =20
> >  	if (only_one_child(bus) && (devfn > 0))
> >  		return 0; /* Already scanned the entire slot */
> > -
> > +	probe_all_fns =3D hypervisor_isolated_pci_functions();
>=20
> [Severity: Medium]
> Can calling hypervisor_isolated_pci_functions() unconditionally here add
> noticeable scan and hotplug overhead on non-s390 platforms?
>=20
> Previously it only ran when function 0 was missing, so populated PCI
> slots, PCIe Downstream Ports, and pciehp_configure_device() skipped it.
> Now every call invokes jailhouse_paravirt(), which is uncached.
>=20
> On non-x86 CONFIG_OF systems, jailhouse_paravirt() calls
> of_find_compatible_node(), taking devtree_lock with IRQs disabled to walk
> the full device tree and causing IRQ latency spikes during hotplug.
>=20
> On x86 guests with CONFIG_JAILHOUSE_GUEST under other hypervisors such as
> KVM, jailhouse_paravirt() executes 256 CPUID VM-exits per call.  Caching
> the result at boot would avoid this overhead.

The increased number of calls is real but I think it's something we
have to accept if we want to keep pci_scan_slot() mostly working as is.
One trivial fix would of course be to drop jailhouse support as the
s390 use case with a compile time constant is free.

Thanks,
Niklas
