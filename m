Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797351702;
	b=Y40wrOq+Bb/9kfBl4pWV76UbY6E232JHicA0jrRus9v/bJ8tdrA2PvDXMoyJmiMKw8OS
	 USf+rObcCXGWhru4QlKjjAYnlQT7AttX/C34LVAr/n2jMhHyYupffm2Z1xiXZlWz/huM/
	 qkteUVJjDz114AZ4rl+c/ZoJjsDj10WJgf2N6lbQcZLIeHLJsCOMIOw3MLrWrrwzr1jxn
	 eSrxdsEN9Um85ZteVOKdTVjwXIwDcVDtlWFz0UiP6eiXQ3tlhnqdzTAqoYWQoiPsLCFvE
	 UaMAIP7FiNMUqunBSm4t+Oi6135Ph8YVHfr8pDr6gmx/xXpXk5xq43KKKkFBHNJ+InQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797351702;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:Date:MIME-Version:User-Agent:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=iSsuFPQQSxzqwXJNtWSca84teMf3DHe5TjrZOzJnEcE=;
	b=t1kgY8yOi0JyQGROAS+ctj6A/Mawwzt8n8Yj/Uc9z7gBC7GwmJTyU3gyHoZduFx9OAIv
	 PkiEy9xcdIO1eUDV+Wtx/JUAxvVMStc0iNC7YLp0qmokTuHKkcQHhWJZIMr2hNM/xT8F9
	 zak9rZgMT8ymKHojcqnK1iQThpTEOIVlbWMdxZEprOLUUBIElxLXkIEfJfajxEawqj0Mh
	 mnfBe7oieXoVt6t47AK+gyvhif3fkE5qr9OU2eN/PbsMixs5S3H0Y+IBJb8cxQJ7FmzKI
	 4IIQRDbnAcR8jqWXRs9TpHzKCXHKexA5UoFiPSxMfvfBk7chHZ2Ga1Ul7D/UbikbCYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=O2I8y6bU;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 272FF606A31D;
	Tue, 15 Dec 2026 16:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 272FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=O2I8y6bU
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFD0JR03555479;
	Tue, 15 Dec 2026 16:21:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=iSsuFP
	QQSxzqwXJNtWSca84teMf3DHe5TjrZOzJnEcE=; b=O2I8y6bUKaVuEmPzCUY0to
	Fur7C/MGhmEdEP2JP2wksJOKcjbbAnRr3rsA07l+Lh5nNAWaLQ0BWc3gv4x310AO
	xdQduKpQhnB2wK13rD9gXQO2/vOzF+GgU78khdjaH2tdNNs8Lg25RCRi/EjO0gMb
	w5neRhuuTVMWSBFmFVLauS6lZH89v8zPUttGu7FtktVMhxDYYAlxP0jGXaqBAwyM
	z+bWK4n3cT8EhzDM1sl4sDCfmdTh8uWT862rz8lyfyKxAkd3z5lfhWVLeSJstJ9r
	+HFDs+hBpIlMbG96PP6boYvSNHW8Gg01EoGiby2PrXdgjESvONKs8LsdBcj8CI6Q
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfqrs3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 16:21:38 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFE8StA2581777;
	Tue, 15 Dec 2026 16:21:37 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jk725rg49-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 16:21:37 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BFGLaGm66847114
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 16:21:36 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1C4D958062;
	Tue, 15 Dec 2026 16:21:36 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 11E9E5805C;
	Tue, 15 Dec 2026 16:21:34 +0000 (GMT)
Received: from [9.68.2.134] (unknown [9.68.2.134])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 16:21:33 +0000 (GMT)
Message-ID: <eb8171f0f91f90a0b8b4220b18029bf31950a6c9.camel@linux.ibm.com>
Subject: Re: [PATCH v6 4/4] PCI: s390: Handle ARI on bus without associated
 struct pci_dev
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
In-Reply-To: <sashiko-outbox-250091@kernel.org>
References: <20261204-ari_no_bus_dev-v6-0-855e75237600@linux.ibm.com>
	 <20261204-ari_no_bus_dev-v6-4-855e75237600@linux.ibm.com>
	 <sashiko-outbox-250091@kernel.org>
Autocrypt: addr=schnelle@linux.ibm.com; prefer-encrypt=mutual;
 keydata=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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 17:20:32 +0100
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
X-Proofpoint-ORIG-GUID: 9o_iMNypuEdc_aVCL9ZQTnmicchWj4es
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX0xxY2pXotuUA
 nuZoxk4Bp7qPt1cCNTbPmfTywMszoFgLnDrBiqwW5tiFqyueMq5No1FsI2CoFtQDogaXKBld5PD
 6+sV38ykjrpi/ftKzoctNYeTGb6GYp8=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2MyBTYWx0ZWRfX2r1J17dJOBOr
 VFk0KdSisVn77HAcN53u8mh9EL8smFgs7D9cD7tIi9Bqb1QhnoTdgqCMxTzr+zoi6oNPZec8Z5O
 3ln5GZAWnrnHGwD+6yK2wxpBhUND1if3aJx5dyxYrRqIS1UKHYb95PpP6V9klQ62UGEGiTprJTv
 3c6R3FJbZasdWdZD7W0JJOtvuYDuC6S4KHCdr2gMba9GgtFS51P+6BmJCnzwD+fPyl3D77KTJLD
 CLE8ssIdsvMYBhA7UexZoklleR2of8nXkzZZWf9FO7FOo412DRcaWuFMSdn7+qMaljGrcUZKbam
 Wsph2PeCB9LXz7V3+6NoMkk5HQB7eOna/u7h47oE8mPRhgmYwiPVRd5EDBIGcHo1PzzE573GZJd
 YfcsdhBc7e1VA0Sh2m2pEQsYRUmvqTEnTSd4ghv0jBlHoKy1sqAjD3ikdSZLYX54i8QioAJSImF
 GxQxl29vxLNQJOOPgdQ==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b216912 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=4SVnw2w_rJAND3A-um0A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: 9o_iMNypuEdc_aVCL9ZQTnmicchWj4es
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150063

On Fri, 2026-12-04 at 15:25 +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Medium] PCI: non-atomic bitfield RMW race on struct pci_bus
>   ari_enabled
> - [Medium] PCI: s390: bitfield race on bus->ari_enabled in
>   zpci_bus_create_pci_bus()
> - [Low] pci: pci_scan_slot() can overflow devfn on bridge-less ARI
>   virtual buses
> --
>=20
> commit 328c80a2ef503c6710f7c3ee7a2cb73d9659c2ec
> Author: Niklas Schnelle <schnelle@linux.ibm.com>
>=20
> PCI: s390: Handle ARI on bus without associated struct pci_dev
>=20
> This commit moves the ari_enabled flag from struct pci_dev to struct pci_=
bus
> so that buses without an associated bridge device can report ARI status. =
 It
> propagates ari_enabled to bridge-less child buses in pci_alloc_child_bus(=
)
> and sets it unconditionally on s390 root buses.
>=20
> > diff --git a/arch/s390/pci/pci_bus.c b/arch/s390/pci/pci_bus.c
> > index 36a4807285fad..df2fa3de3e784 100644
> > --- a/arch/s390/pci/pci_bus.c
> > +++ b/arch/s390/pci/pci_bus.c
> > @@ -192,7 +192,14 @@ static int zpci_bus_create_pci_bus(struct zpci_bus=
 *zbus, struct zpci_dev *fr, s
> >  	bus =3D pci_create_root_bus(NULL, ZPCI_BUS_NR, ops, zbus, &zbus->reso=
urces);
> >  	if (!bus)
> >  		goto out_remove_msi_domain;
> > -
> > +	/*
> > +	 * On s390 PCI buses are virtualized and the bridge
> > +	 * devices are invisible to the OS.  Thus the normal
> > +	 * ARI detection does not work. At the same time firmware
> > +	 * has always enabled ARI. Reflect the actual state by
> > +	 * setting ari_enabled unconditionally on the bus.
> > +	 */
> > +	bus->ari_enabled =3D 1;
> >  	zbus->bus =3D bus;
> >  	dev_set_msi_domain(&zbus->bus->dev, zbus->msi_parent_domain);
>=20
> [Severity: Medium]
> Can setting bus->ari_enabled here race with a concurrent sysfs bus rescan=
?
>=20
> CPU0                                CPU1
> zpci_bus_create_pci_bus()
>   pci_create_root_bus()
>     device_register(&bus->dev)
>                                     rescan_store()
>                                       pci_scan_child_bus_extend()
>                                         read bitfield (ari_enabled=3D0)
>   bus->ari_enabled =3D 1
>                                         bus->is_added =3D 1  <-- data rac=
e
>=20
> During dynamic zPCI hot-add, zpci_bus_create_pci_bus() holds only
> zpci_add_remove_lock, while rescan_store() holds only
> pci_rescan_remove_lock.  Because pci_create_root_bus() publishes bus->dev
> before returning and ari_enabled shares a 32-bit bitfield word with
> is_added in struct pci_bus, the non-atomic read-modify-write for
> bus->is_added =3D 1 can overwrite bus->ari_enabled back to 0.
>=20
> Since bus->self is NULL on s390, pci_configure_ari() never restores
> ari_enabled, leaving pci_ari_enabled(bus) false for all subsequent scans
> and SR-IOV setup on that bus.  Setting ari_enabled before bus publication
> (for example in pcibios_root_bridge_prepare()) or holding
> pci_lock_rescan_remove() around root bus setup avoids the race.

For the next version I'm planning to use pcibios_root_bridge_prepare()
as suggested above to eliminate this race.

>=20
> [ ... ]
>=20
> > diff --git a/drivers/pci/probe.c b/drivers/pci/probe.c
> > index 404dce0a4f80f..fca0344957c88 100644
> > --- a/drivers/pci/probe.c
> > +++ b/drivers/pci/probe.c
> > @@ -1240,6 +1240,7 @@ static struct pci_bus *pci_alloc_child_bus(struct=
 pci_bus *parent,
> > =20
> >  	if (!bridge) {
> >  		child->dev.parent =3D parent->bridge;
> > +		child->ari_enabled =3D parent->ari_enabled;
> >  		goto add_dev;
> >  	}
>=20
> [Severity: Low]
> Can setting child->ari_enabled here cause pci_scan_slot() to pass a devfn
> larger than 255 to pci_scan_single_device()?
>=20
> When virtfn_add_bus() adds a virtual SR-IOV child bus, child->self is NUL=
L
> while child->ari_enabled is now 1.  A sysfs rescan via bus_rescan_store()
> calls pci_scan_slot() for devfn =3D 0x08, 0x10, ..., 0xf8 because
> only_one_child() returns 0 when bus->self is NULL.
>=20
> If a non-conforming VF at devfn >=3D 8 exposes PCI_EXT_CAP_ID_ARI with a
> non-zero Next Function Number, next_ari_fn() returns an absolute 8-bit
> function number, and pci_scan_slot() passes devfn + fn (up to 503) to
> pci_scan_single_device().  On controllers that shift devfn into
> config-space addresses without masking (such as cfg0_map() in
> drivers/pci/controller/pci-loongson.c), this overflows into the bus numbe=
r
> bits and scans another bus.

In the next version this will be taken care of by the a check for
pci_ari_enabled() to only_one_child() as I mentioned in my response on
patch 3.

>=20
> > diff --git a/include/linux/pci.h b/include/linux/pci.h
> > index 5cac6b6d40944..f1e66205d21b4 100644
> > --- a/include/linux/pci.h
> > +++ b/include/linux/pci.h
>=20
> [ ... ]
>=20
> > @@ -744,6 +743,7 @@ struct pci_bus {
> >  	unsigned int		is_added:1;
> >  	unsigned int		unsafe_warn:1;	/* warned about RW1C config write */
> >  	unsigned int		flit_mode:1;	/* Link in Flit mode */
> > +	unsigned int		ari_enabled:1;   /* ARI forwarding */
> >  };
>=20
> [Severity: Medium]
> Can packing ari_enabled into the same bitfield word as flit_mode cause a
> data race between pci_configure_ari() and pcie_bwnotif_irq()?
>=20
> CPU0                                CPU1
> pci_configure_ari()
>   pcie_capability_set_word(...)
>                                     pcie_bwnotif_irq()
>                                       __pcie_update_link_speed()
>                                         read bitfield (ari_enabled=3D0)
>   dev->bus->ari_enabled =3D 1
>                                         bus->flit_mode =3D ...  <-- data =
race
>=20
> pci_configure_ari() writes dev->bus->ari_enabled in process context with
> IRQs enabled while holding only pci_rescan_remove_lock.  Concurrently,
> pcie_bwnotif_irq() updates bus->flit_mode on the same port->subordinate
> bus in hardirq context with no locks held.
>=20
> Because these flags share a 32-bit storage unit, a non-atomic
> read-modify-write can overwrite bus->ari_enabled back to 0 after
> PCI_EXP_DEVCTL2_ARI is set in hardware, causing sriov_init() to clear
> PCI_SRIOV_CTRL_ARI and next_fn() to miss ARI functions, or silently lose
> updates to bus->flit_mode.  Making ari_enabled a separate bool (or
> synchronizing writes to the shared flags) avoids the bitfield race.

This is the issue I'm currently hung up on. It appears real though the
race window is quite small. But both solutions I can think of so far
are somewhat ugly or invasive. Either we could put ari_enabled or
flit_mode in it's own storage unit or we could replace the struct
pci_bus bitfields with set_bit()/clear_bit() priv_flags.

Thanks,
Niklas
