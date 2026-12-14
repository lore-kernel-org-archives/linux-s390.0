Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253660;
	b=42EdYgxHpzYxVX6Q2t4guSu9fbd5wDToU9lWV3U3GQeyutyKOq3JT+6+hij2mCiCDGkG
	 E0fU77HZ8uTYEuOMsCKzeRwJuJCff+Mo+o+mIyCFDWRFhZa2I5SfEH4aMHU8HFHV+7ot6
	 cMyEPeWcJFb+702fN6SziNSV/VeDkAV3xadiH35IYyJ+JjlmNuzkMBMwZJ6qDYh/RbTSE
	 d+g+vRBIPNu01uOEvzEoXVfUDHm2GVEYJ0yZdhfIf+n7aQFGWOac9wcdfLoOjrydLz+B9
	 H32IXZfyaKLwGShdFQncmDD+yIiUs9hLO78TkP+SiNMUP0C8QhvoOS1rVVzRa6gFp/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253660;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:Date:MIME-Version:User-Agent:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MUWt2+NwONUwVvWvefNh40u90FVES2NSxKMnXk88NJ8=;
	b=13hTZcLU+CPIbP7crOv1LJTPv1sv/VJxmGQHU1xMWsoY54XvBDLRtIuqzkh6Lcj3RPwe
	 jLGeQ9T1VuzkpoTF8aO6rfMHgOMyeaxapUepwc0gztANgYAl79HJrnzfPjMZBfDNT493o
	 KPd2ZUKyAu6PiK7v8VllOV4oUNBAyPBZqoZyZNrWzTuYxsDI4jbgmBAaRozK2fbXrQhba
	 MZK6CXvXdOi0Bt9LdRVzp8mntnGYPBDeKXctJUmYiWwUMFsYiLWIlgrvq19el9dwc7Hx6
	 JYPjEC8sWzjuClo8lhThumKIRa/eXPbNNJWmC1F+pvloJUIl/1Vb3Jp90tBH5Mk2oOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ieUO4gvB;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DE58606A31D;
	Mon, 14 Dec 2026 13:07:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DE58606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=ieUO4gvB
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBUSHk1613227;
	Mon, 14 Dec 2026 13:07:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=MUWt2+
	NwONUwVvWvefNh40u90FVES2NSxKMnXk88NJ8=; b=ieUO4gvBJpQZgKpSf0C3Z3
	/zfTVNGRnMdnRzD2OB/yGOAMrysEpnGhyUVQ62UeNNBnCBjG8dzRJuchlDYq9l4E
	I22Y0/JN/mn+f8pWFE6zMGEenriXah4bqv/5PMt+7oLwfesNJj/kk2pbrNVxYlXq
	J8Rlu9D0vtqr87ZWTwnSGgy17ZnmvaGGwlUdofcptXugP5UtIemJEqIVfnJUMIFz
	mbfreGETk0Hm160PG0q74GncOJaBx2ng56oc3w0NIDa7NZw6ffqxiO2yQq8E0SpJ
	CcKBB0jjrgwaJNNbxdLR450HPIq/ypAvvnWhtgMj11oBtCWc/I8qJkBuEq/Wc29g
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jhhjpdru7-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:07:21 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEBJKx0815552;
	Mon, 14 Dec 2026 13:07:20 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9ycqmn-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 14 Dec 2026 13:07:20 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (smtpav04.wdc07v.mail.ibm.com [10.39.53.231])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BED7IrL19071548
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 14 Dec 2026 13:07:18 GMT
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 901455805E;
	Mon, 14 Dec 2026 13:07:18 +0000 (GMT)
Received: from smtpav04.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6431858050;
	Mon, 14 Dec 2026 13:07:13 +0000 (GMT)
Received: from [9.111.56.131] (unknown [9.111.56.131])
	by smtpav04.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 14 Dec 2026 13:07:13 +0000 (GMT)
Message-ID: <626da91a862b47e62aa43d2ffa54e35aebe851b3.camel@linux.ibm.com>
Subject: Re: [PATCH v6 3/4] PCI: Fix isolated PCI function probing with ARI
 and SR-IOV
From: Niklas Schnelle <schnelle@linux.ibm.com>
To: Bjorn Helgaas <bhelgaas@google.com>, Huacai Chen
 <chenhuacai@kernel.org>,
        Jan Kiszka <jan.kiszka@siemens.com>, Rob Herring
 <robh@kernel.org>
Cc: Juergen Gross <jgross@suse.com>, Ajay Kaher <ajay.kaher@broadcom.com>,
        Alexey Makhalov <alexey.makhalov@broadcom.com>,
        Broadcom internal kernel
 review list	 <bcm-kernel-feedback-list@broadcom.com>,
        Thomas Gleixner
 <tglx@kernel.org>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Krzysztof
 =?UTF-8?Q?Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Manivannan
 Sadhasivam	 <mani@kernel.org>,
        Bibo Mao <maobibo@loongson.cn>,
        linux-s390	
 <linux-s390@vger.kernel.org>, loongarch@lists.linux.dev,
        Farhan Ali	
 <alifm@linux.ibm.com>,
        Matthew Rosato <mjrosato@linux.ibm.com>,
        Tianrui
 Zhao	 <zhaotianrui@loongson.cn>,
        Gerald Schaefer
 <gerald.schaefer@linux.ibm.com>,
        Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev
 <agordeev@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>,
        Christian
 Borntraeger <borntraeger@linux.ibm.com>,
        Gerd Bayer	
 <gbayer@linux.ibm.com>, linux-pci@vger.kernel.org,
        virtualization@lists.linux.dev, x86@kernel.org
In-Reply-To: <20261204-ari_no_bus_dev-v6-3-855e75237600@linux.ibm.com>
References: <20261204-ari_no_bus_dev-v6-0-855e75237600@linux.ibm.com>
	 <20261204-ari_no_bus_dev-v6-3-855e75237600@linux.ibm.com>
Autocrypt: addr=schnelle@linux.ibm.com; prefer-encrypt=mutual;
 keydata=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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Mon, 14 Dec 2026 14:06:12 +0100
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
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-GUID: k26wxRjVU-mVhmecdSabS5aBawt63qda
X-Authority-Analysis: v=2.4 cv=cZZHPXDM c=1 sm=1 tr=0 ts=6b1fea09 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=zyb2dW3WVJDXukUcsf8A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXzUG6oy3yy4z9
 8tCCRAo5kUgBYiXjSH+oTFwvWgP2wqGCvYTZmV5MWNDBZ6hE/PImn4N3dPewFsN6sUeNsSG56GX
 K7WmmA/5R180O5N9BrJw+U9wOHAa10s=
X-Proofpoint-ORIG-GUID: -53aXLG8H7DZ5UAk3pD3NuYbRhlRZxNK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA1MSBTYWx0ZWRfXxy7Ghv2AsdBs
 SB3KY5BZiEYD+PNLorUFPpF8sVgYXbFixkFEEHC5VD7OQF3zc3gmYDpICZieJ9DkMUVZTYX5R1r
 Hv6dPlkYCafrrc9G63emJ1mz1+OvxvjpGvT83GPPat8ISEbKPqfVkYSgvbDUPiB7wx4GLOVAHad
 /m5W38T9a3rUc8xreufzido80xjQfj73Jk1kesSfbZEQLHyGxWFyF/4UWyq2qZZkjnEOLJNUDNm
 1RO/7muWKjcMWd1A4zh8zu+piUujLOTHKD4WhXxWXrjjkvyZOT0j8+ltulIUW6dfDpuAYAqMSWv
 /HgkqF2PTJZnP8hFNsq1FVQcTwAwXcE3L/dNKHHR/2wpgHwIJ6sbZjj54bn5thMynG2CFYMIbBy
 1jkesaIzoI9qI9XWgciJbYlyta6V14S/Yecm/SLzxakaj66b09rChCuMQ3ps9kfKazBSr4jHpfg
 xyvI7KWwG7SPv10tanQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_03,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 phishscore=0 priorityscore=1501 adultscore=0
 spamscore=0 impostorscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140051

On Fri, 2026-12-04 at 15:14 +0100, Niklas Schnelle wrote:
> When the isolated PCI function probing mechanism is used in conjunction
> with ARI or SR-IOV it may not find all available PCI functions. In the
> case of ARI the problem is that ARI chains may be broken or not even
> have a starting point when only a subset of the device's functions is
> passed-through.
>=20
> For SR-IOV things are more complex. Here the problem is that the check
> for multifunction may fail. One example where this can occur is if the
> first passed-through function is a VF with devfn 8. Now in
> pci_scan_slot() this means it is fn 0 and thus multifunction doesn't get
> set. Since VFs don't get multifunction set via PCI_HEADER_TYPE_MFD it
> remains unset and probing stops even if there is a devfn 9.
>=20
> Now, at the moment both of these issues are hidden on s390. The first
> one because ARI is detected as disabled, as struct pci_bus's self is
> NULL, even though firmware does enable and use ARI. The second issue is
> hidden as a side effect of commit 25f39d3dcb48 ("s390/pci: Ignore RID
> for isolated VFs"). This is because VFs are either put on their own
> virtual bus, if the parent PF is not passed-through to the same instance,
> or VFs are hotplugged once SR-IOV is enabled on the parent PF and then
> pci_scan_single_device() is used.
>=20
> Still, especially the first issue prevents correct detection of ARI and
> the second may be a problem for other users of isolated function
> probing. Fix both issues by doing the obvious thing and scanning all
> possible functions which is generally safe on platforms where config
> space access is virtualized and fast enough on s390 due to a short
> circuit of config access for missing functions.
>=20
> Cc: stable@vger.kernel.org
> Fixes: 189c6c33ff42 ("PCI: Extend isolated function probing to s390")
> Link: https://lore.kernel.org/linux-pci/d3f11e8562f589ddb2c1c83e74161bd89=
48084c3.camel@linux.ibm.com/
> Signed-off-by: Niklas Schnelle <schnelle@linux.ibm.com>
> ---
>  drivers/pci/probe.c | 33 ++++++++++++++++++---------------
>  1 file changed, 18 insertions(+), 15 deletions(-)
--- snip ---
> =20
>  /**
> @@ -2887,11 +2888,12 @@ static bool pci_stop_at_missing_fn0(struct pci_bu=
s *bus)
>  int pci_scan_slot(struct pci_bus *bus, int devfn)
>  {
>  	struct pci_dev *dev;
> +	bool probe_all_fns;
>  	int fn =3D 0, nr =3D 0;
> =20
>  	if (only_one_child(bus) && (devfn > 0))
>  		return 0; /* Already scanned the entire slot */
> -
> +	probe_all_fns =3D hypervisor_isolated_pci_functions();
>  	do {
>  		dev =3D pci_scan_single_device(bus, devfn + fn);

On interesting finding I stumbled over working through Sashiko's
comments. In the ARI case the *existing* code is very subtle. When ARI
is enabled next_fn() -> next_ari_fn() returns the 8 bit Next Function
Number from the ARI capability as fn.=C2=A0

So in this loop fn is either a 3 bit offset to be added on the passed
devfn when ARI is not used, or it is an absolute 8 bit function number
if ARI is used. In the latter case adding it to a non 0 devfn could
easily overflow the 8 bit devfn / function number space. So the above
devfn + fn experssion is only fine because devfn usually remains 0 in
the ARI case. In fact I believe with PCI_SCAN_ALL_PCIE_DEVS set e.g.
via pci=3Dpcie_scan_all plus ARI, devfn will go above 255 and would
genereate mis-addressed config cycles.

>  		if (dev) {
> @@ -2899,10 +2901,11 @@ int pci_scan_slot(struct pci_bus *bus, int devfn)
>  				nr++;
>  			if (fn > 0)
>  				dev->multifunction =3D 1;
> -		} else if (fn =3D=3D 0 && pci_stop_at_missing_fn0(bus)) {
> -			break;
> +		} else if (fn =3D=3D 0) {
> +			if (pci_stop_at_missing_fn0(bus, probe_all_fns))
> +				break;
>  		}
> -		fn =3D next_fn(bus, dev, fn);
> +		fn =3D next_fn(bus, dev, fn, probe_all_fns);
>  	} while (fn >=3D 0);
> =20
>  	/* Only one slot has PCIe device */
