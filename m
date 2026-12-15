Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797325671;
	b=MgaApovr1+aBSn89UgQZP73X/SKS2+tawVaTlSYkjsMcGrgweAzlYic5y2R5eBgR2FiI
	 YnDwJU5q6NS2b84J1M6qYZUntGVOicAmM+L4QMaVFv5u6dGYC6lCCbLG3j/UAseBvfHg9
	 Hg4CoeK5B9sIs0rzoAFbzT8Xz9VYlwOaLDWVdagVASLj6pED7CS2nfz4hAXAlYSoG2UGF
	 jT1F9b6z5aGxaXpqTy44HPDemXF8LaNHPQp0l0AuRcuS7GdUylDLKPO/NqUa8KRbSeZFO
	 uHu+DkmTZfZ+7gymyoi1hlVMsMyyBgqh7/wTWe5txceGC3rDQof7qE5jeHaMbo3S32Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797325671;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:Date:MIME-Version:User-Agent:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=/johyYov9VjuuKMOsouSlHDtJ0ijWDDNnDyGLHRIOLU=;
	b=1tHUO3rm5t7BHwtCgMXOVjza5eNktTirW1Nmjm3DoN2t8T/z6Wb5awhJWlVjYKpn6iYd
	 LdetRcB1W3XtOyH8pyKZ5wR+2m+FLP8sbRZhUiBDmCbZJqxH+f3D7NGhMAiOOm2kqc/yb
	 dYffkSNGxHmDmZUQjKj1sSeWgNv4PXrPLXMYhmScU5n6UlaOgpOy61xEzpEUlED61GoPp
	 lvGw8zM1I+PkLaX7Ji3Nfj8ytwGMCBJuizNCRc1Wsou96DmgMcE3q8Cgctm0hSLo9vi8m
	 EOd5ifKM+kS+KLO9jQXy4XftfCOtwW8i8v82EwFDB6LEHs1SEZ0K3qKJ1TdY367mO2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NwLuIBtD;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 270D4606A31D;
	Tue, 15 Dec 2026 09:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 270D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NwLuIBtD
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3URAm2245172;
	Tue, 15 Dec 2026 09:07:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=/johyY
	ov9VjuuKMOsouSlHDtJ0ijWDDNnDyGLHRIOLU=; b=NwLuIBtDzNvxWly3ZxKuLs
	qWBzm071lGsuZl/fmG0pB1DfKGdKbrBwwGuYQtv1XmJ1RsPji+cHc5DTKFO22iLU
	FlAR9LHrk4Cfj+fkpV3j9TlBtiKJg4vVYfFSw37LeWVfj+UHOJ4DkXxNOPAmSEDY
	mUzFHaMilw5KePVlgN6U72oUZlRJg3dvulXPZ2r5D9ibsA8InMDKTsnxQZjhzmvK
	2r8dCMdABgEnmEYnTBah2tqZPgnKjZ4JXKGeih+CZb0U8YSnLxpCmUXwnkOhZdRc
	unyJ+xbiVlq7n2DhtP/e9Bf9AArrWVxE6w9tO41PwTpH7dcPOqVLjxhMpLUtFSYg
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgygfns75-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 09:07:28 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF8DJUq1867308;
	Tue, 15 Dec 2026 09:07:27 GMT
Received: from smtprelay06.wdc07v.mail.ibm.com ([172.16.1.73])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jhk9ygepa-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 15 Dec 2026 09:07:27 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (smtpav06.wdc07v.mail.ibm.com [10.39.53.233])
	by smtprelay06.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BF97Pgo15205104
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 09:07:25 GMT
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id C527958054;
	Tue, 15 Dec 2026 09:07:25 +0000 (GMT)
Received: from smtpav06.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 4A6B55803F;
	Tue, 15 Dec 2026 09:07:20 +0000 (GMT)
Received: from [9.68.2.134] (unknown [9.68.2.134])
	by smtpav06.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 15 Dec 2026 09:07:20 +0000 (GMT)
Message-ID: <7a44909f2091a9d3f32689b2243f11ca9216d594.camel@linux.ibm.com>
Subject: Re: [PATCH v6 2/4] PCI: loongson: Handle missing function 0
 explicitly not via isolated functions
From: Niklas Schnelle <schnelle@linux.ibm.com>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Jan Kiszka
 <jan.kiszka@siemens.com>,
        Rob Herring <robh@kernel.org>, Juergen Gross
 <jgross@suse.com>,
        Ajay Kaher <ajay.kaher@broadcom.com>,
        Alexey Makhalov
 <alexey.makhalov@broadcom.com>,
        Broadcom internal kernel review list	
 <bcm-kernel-feedback-list@broadcom.com>,
        Thomas Gleixner <tglx@kernel.org>,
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
In-Reply-To: <CAAhV-H5mx+d=+hz=wsTAvf0X00Ggi1QmXCDLkBS5L1PsSdCrSQ@mail.gmail.com>
References: <20261204-ari_no_bus_dev-v6-0-855e75237600@linux.ibm.com>
	 <20261204-ari_no_bus_dev-v6-2-855e75237600@linux.ibm.com>
	 <CAAhV-H5mx+d=+hz=wsTAvf0X00Ggi1QmXCDLkBS5L1PsSdCrSQ@mail.gmail.com>
Autocrypt: addr=schnelle@linux.ibm.com; prefer-encrypt=mutual;
 keydata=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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 15 Dec 2026 10:06:18 +0100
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
X-Proofpoint-ORIG-GUID: vrPGMW-Lva2M6F-RjtZuhuYRVx_l_d8_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX+VVahxNiILF4
 SBTbB/m5EYMDoeJXYGUzzgV9YfFd51uYiHaKSzjklG5anT7iX7J9kugLx9Qkh7J3Rh8cKBqU/p6
 DSj/dHzguWj+FuJzRtCPKUvAJkGz8og=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzNSBTYWx0ZWRfX23AjL9Wj73b5
 QuhgxHY0oOPCVmY0JzTeuUfbmqbf4Dj9qe3GJ5D3MJsEs0g5VYRjEhRUc7QB9CgL2t7GvSiYpxW
 ux9g6aa6J7AwWGCWecoMnInk1ldhzZ9v4oAbeskRq7Auxxu3S84ImAqzAOOhuBkzWUAnK7DjJbq
 HQQDS/4O65NZrfIIhtiq/VfDQpLoNBIBuCLqb7M0Qom3AQ8oxr1AKPoSU+4fARRzeQ4klrybMNl
 L2Q/4PmgHf2+l7uUXelInqkbsbtr/Xz2VRtiw5GBrWgdZoJ1RbEtJ3fG5Ad0j+a8SyPh5Q+ngK5
 FQV8v/3XWxyxoR88sO1rPos4udamS5AcKSHfCemgrM3v6Ct5aUK/u22d3PjNNQfYnDtl/HMo2ZO
 y3FgJ4/jPoXgs34+JK+MBkE4Mlcn55HHMSR9QKv7DKMCQEj4nqbhfOCbWOg+KPKTL4CK/CY2wfI
 1igJeefYHS27BUEHP+g==
X-Authority-Analysis: v=2.4 cv=PdVqFShd c=1 sm=1 tr=0 ts=6b210351 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=pGLkceISAAAA:8 a=VnNF1IyMAAAA:8 a=tS6lorp4QwwRA_1C7J4A:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: txeEutDXd87CJlWSegvmWjbSZ0MGWgux
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 malwarescore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 suspectscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150035

On Fri, 2026-12-11 at 17:33 +0800, Huacai Chen wrote:
> Hi, Niklas,
>=20
> Sorry for the long delay and thank you for your patch. It works
> generally but can still be improved.

Glad to hear it works. I'm still working on the other Sashiko feedback
and I think I actually found a way to make pci_scan_slot() generally
easier to follow. Will hopefully send a new version soon.

>=20
> On Fri, Dec 4, 2026 at 10:14=E2=80=AFPM Niklas Schnelle <schnelle@linux.i=
bm.com> wrote:
> >=20
> > Since commit a02fd05661d7 ("PCI: Extend isolated function probing to
> > LoongArch") LoongArch indicates support for isolated PCI functions. In
> > later patch proposals it turned out however that the real use case for
> > LoongArch is actually a hardware quirk where a PCI device has function
> > 0 disabled. At the same time some Loongson systems can't handle
> > probing for PCI functions blind as seen at the link. This is however
> > required to handle arbitrary topologies of isolated PCI functions. Thus
> > interfering with the primary use case of isolated PCI function probing
> > on hypervisors that pass-through individual functions.
> >=20
> > Detangle this mess by introducing an explicit PCI bus flag for the bare
> > metal use case of missing PCI function 0 which triggers the same
> > behavior as current isolated function probing. With the bare metal case
> > handled stop claiming isolated PCI function pass-through for LoongArch.
> >=20
> > Cc: stable@vger.kernel.org
> > Fixes: a02fd05661d7 ("PCI: Extend isolated function probing to LoongArc=
h")
> > Link: https://lore.kernel.org/lkml/CAAhV-H6qqppoX_G5KrWmPor16bXfvNTE2x8=
Xx6yajAYPqxpigw@mail.gmail.com/
> > Link: https://lore.kernel.org/linux-pci/20251014074100.2149737-1-chenhu=
acai@loongson.cn/
> > Signed-off-by: Niklas Schnelle <schnelle@linux.ibm.com>
> > ---
> >  drivers/pci/controller/pci-loongson.c | 16 ++++++++++++++++
> >  drivers/pci/probe.c                   | 22 ++++++++++++++--------
> >  include/linux/hypervisor.h            |  3 ---
> >  include/linux/pci.h                   |  1 +
> >  4 files changed, 31 insertions(+), 11 deletions(-)
> >=20
> > diff --git a/drivers/pci/controller/pci-loongson.c b/drivers/pci/contro=
ller/pci-loongson.c
> > index 6c0b7a3f4ba0..6241b8038fe1 100644
> > --- a/drivers/pci/controller/pci-loongson.c
> > +++ b/drivers/pci/controller/pci-loongson.c
> > @@ -252,6 +252,19 @@ static void __iomem *cfg1_map(struct loongson_pci =
*priv, struct pci_bus *bus,
> >         return priv->cfg1_base + addroff;
> >  }
> >=20
> > +static int pci_loongson_add_bus(struct pci_bus *bus)
> > +{
> > +       /*
> > +        * Some Loongson systems rely on PCI devices with
> > +        * a disabled function 0. Tell common code to keep looking
> > +        * for PCI functions even if function 0 is missing.
> > +        * This does not drop the checks for ARI and multifunction.
> > +        */
> > +       bus->bus_flags |=3D PCI_BUS_FLAGS_MAYBE_NO_FN0;
> We can only set this flag for the root bus.

Done, that should also take care of the, already fringe, data race that
Sashiko reported.

>=20
> > +
> > +       return 0;
> > +}
> > +
> >  static bool pdev_may_exist(struct pci_bus *bus, unsigned int device,
> >                            unsigned int function)
> >  {
> > @@ -317,6 +330,7 @@ static struct pci_ops loongson_pci_ops =3D {
> >         .map_bus =3D pci_loongson_map_bus,
> >         .read   =3D pci_generic_config_read,
> >         .write  =3D pci_generic_config_write,
> > +       .add_bus =3D pci_loongson_add_bus,
> Put .add_bus before .map_bus is a little better.

Done.

>=20
> >  };
--- snip ---
