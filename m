Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797932602;
	b=w1l8pmvi2ApA3VeN5I/ZNgB7rBNy1LMDk/Oqa+YdfZVgTSYGV13XePsrBsScxBXKRhQG
	 oQHXPcZBBSYPruCg6MlzP4jBOChefURklC/PTBSciJLFg/uDINkLDjjdI0FgHW4smInhG
	 XCj4eOrc55B2I7fUJBp9Xb3A++Xpr3ReYD4jr2wplj9Q1IvLjTATMUegANxjWZhD6DJlS
	 15je0tBr1saNj98So6KBRFPEFrXTXUk4Nvk530uz620W9so9709CYaIR6lW/c4OgkrsUO
	 Vm25/u4KzDnWaCceVDMAkUWsR8aBVvPFDSKWTOYeJ165Tlj9ogWdVMayFmdB9gtrHSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797932602;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Autocrypt:Content-Type:
	 Content-Transfer-Encoding:Date:MIME-Version:User-Agent:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MY2h8/EahEKQVcCOaGFbyeb4fg561G5Tzad0xF+OYPc=;
	b=3AKiqCc+Jl1zT3TF3NPT0dFVXUuuS6Y3nCwJ++Wwsa8ieYkzKVlM4asSByZSTmDyXk0k
	 5x9FAXiuGRIxF06mcTkKkM6SZEsUky18we3jN+TY4Y/3/G8PAZHbM+ih1mvRgo4ybbSUm
	 eZp/0lJ4yOuzkj+Fu++8xt48HnmXKo3uXUMme9nl6Ac01gLylzKtk4WmOvMHyjdtbIwh9
	 JP6S1wC+Kp8CfbbXFBsHBqRa9n76jXdG4OKMHF2Buh8e5cyHRqG1ji6e0UGDq5BD5CBy+
	 lUL4h8zavOxorowxhWCOiVAyTXL6cLnI1RA4incnnjVX2HVUl4EyOy2eW90Oq3/ozFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nnYCZKZJ;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5495606A31A
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 09:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5495606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=nnYCZKZJ
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9UUWG094239
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 09:43:20 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=MY2h8/
	EahEKQVcCOaGFbyeb4fg561G5Tzad0xF+OYPc=; b=nnYCZKZJYFYuaTA+qdOpTS
	yYe+J5QtgWtbXi5PjkoKrVyW5k4EprHD/kagig9HujhV5t54O5C5Eg+Pp7a7hfVl
	VE5Do0Jg155Ik5FoaH2vBeWoICGpcTo9IrigvbQPKn8O97oJ204dww/CKzCZiQ5n
	p7x2xtxGrZMn++ASe2Np4631ddRLXlGcCEra9lx3+8lEsI+e/kRSIjj5D9RccOpY
	HipoS+t93PyRQe8ALoSdoIN6FRPjjGYIVIgm6nW7thQkcR0lUJSrWRulafOr6E2w
	vX5wjzJXIXfZ7RvQG21Spi5ixnk57OvFcsUv47z61CrjqX7EjxqTVVsy6FfDChkA
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkd479-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 09:43:20 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BM9JN6D545902
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 09:43:19 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jp6xyfwtq-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 09:43:19 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BM9hIXm17957506
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 09:43:18 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 90C8158061;
	Tue, 22 Dec 2026 09:43:18 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 1D5B858069;
	Tue, 22 Dec 2026 09:43:17 +0000 (GMT)
Received: from [9.111.54.181] (unknown [9.111.54.181])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 09:43:16 +0000 (GMT)
Message-ID: <15d12438e2425b881f5dc30bb2f37685e463280c.camel@linux.ibm.com>
Subject: Re: [PATCH v1 3/4] s390/pci: Use READ_ONCE/WRITE_ONCE for function
 handle accesses
From: Niklas Schnelle <schnelle@linux.ibm.com>
To: Farhan Ali <alifm@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, gbayer@linux.ibm.com, bblock@linux.ibm.com
In-Reply-To: <20261221175948.925-4-alifm@linux.ibm.com>
References: <20261221175948.925-1-alifm@linux.ibm.com>
	 <20261221175948.925-4-alifm@linux.ibm.com>
Autocrypt: addr=schnelle@linux.ibm.com; prefer-encrypt=mutual;
 keydata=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
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Tue, 22 Dec 2026 10:42:15 +0100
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
X-Proofpoint-GUID: Q2MvndAdO7pBK0cg9fuhckT2CDSOwRTz
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDAyMSBTYWx0ZWRfX7vfNnf1utnWx
 SRVnsyw0VkBtJ3IIoBot16XfKwW/7mMXxtNd5h4lL4z0+zkUKGbJqZRRUV1DR+Qu0cdkHwC3CKd
 f6fGv5ercnNrsUuuhXJpR7UY8vxOASY=
X-Proofpoint-ORIG-GUID: Q2MvndAdO7pBK0cg9fuhckT2CDSOwRTz
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2a4638 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=QF0JcJ4kkKhIpAxmhjMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDAyMSBTYWx0ZWRfX4XnjM6Niv4lo
 fre8MBPJLACZmVAeqm/mY9mqUWZtMT180kIhqz8YXk0Ucg7mjaAWh8PCHG/g8H39kWI5BOAFbYq
 u5n2S+ytiy0Ej1RBjJBX64WLBc57fMbFJ5o8/11Ofrg7REhv+PFJ/TA3eSH3xHegZ5LsT0c2dsi
 S7rom+2ILxwOVrPR0O0tvYTwYVx3VVVT9GKJcBEgkbyDms5xloPGmvWO16o3/9XWbmpAlO7uK8I
 thoJl9FmOfaMesOcNG2/x5xRYK13nwV414UvXC+vMT/RWFJzEUd3LyHjzWBhuoU7SMbgXKjtEIe
 LSSiQNvm+E3eRutyVURa1AqdKP8G7TKh7G+zSkyUurqmYpcQcBirhUFHZaQt8HDFxPws5B+R9fY
 dHfclLFY93H9N4IZ6SfFJktDE59HLxRRO+t03o+/IdiSEc+CDfQe8qNPpuRZDoRDB91QL3VWZjq
 h6snog4kssJ+VMBWRNQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220021

On Mon, 2026-12-21 at 09:59 -0800, Farhan Ali wrote:
> The function handle is updated by zpci_update_fh() under state_lock, but
> many readers (config space, MSI, IOMMU flush, FMB, sysfs) run without it.
> Using plain loads can lead to undefined behavior.
>=20
> Add a zdev_fh() accessor using READ_ONCE() and use it for lockless
> readers. Pair it with WRITE_ONCE() in zpci_update_fh().
>=20
> Suggested-by: Niklas Schnelle <schnelle@linux.ibm.com>
> Signed-off-by: Farhan Ali <alifm@linux.ibm.com>
> ---
>  arch/s390/include/asm/pci.h        |  9 ++++++--
>  arch/s390/kvm/s390/pci.c           |  6 +++---
>  arch/s390/pci/pci.c                | 34 +++++++++++++++---------------
>  arch/s390/pci/pci_clp.c            |  4 ++--
>  arch/s390/pci/pci_event.c          |  2 +-
>  arch/s390/pci/pci_insn.c           |  2 +-
>  arch/s390/pci/pci_irq.c            |  8 +++----
>  arch/s390/pci/pci_sysfs.c          | 11 ++++++++--
>  drivers/iommu/s390-iommu.c         |  6 +++---
>  drivers/pci/hotplug/s390_pci_hpc.c |  2 +-
>  drivers/s390/net/ism.h             |  6 +++---
>  drivers/vfio/pci/vfio_pci_zdev.c   |  2 +-
>  12 files changed, 52 insertions(+), 40 deletions(-)
>=20
> diff --git a/arch/s390/include/asm/pci.h b/arch/s390/include/asm/pci.h
> index 1ae90020d97b..bf326329ed0a 100644
> --- a/arch/s390/include/asm/pci.h
> +++ b/arch/s390/include/asm/pci.h
> @@ -156,7 +156,7 @@ struct zpci_dev {
>  	struct mutex state_lock;	/* protect state changes */
>  	enum zpci_state state;
>  	u32		fid;		/* function ID, used by sclp */
> -	u32		fh;		/* function handle, used by insn's */
> +	u32		_fh;		/* function handle, used by insn's. */

As also noticed by Sashiko with this but not patch 4 applied there is a
missed conversion and thus compilation failure:

arch/s390/pci/pci_report.c:156:47: error: no member named 'fh' in 'struct z=
pci_dev'
  156 |         ret =3D sclp_pci_report(&report->header, zdev->fh, zdev->fi=
d);
      |                                                ~~~~  ^

This is then fixed in patch 4 but for bisectability we need it here already=
.

>  	u32		gisa;		/* GISA designation for passthrough */
>  	u16		vfn;		/* virtual function number */
>  	u16		pchid;		/* physical channel ID */
> @@ -223,9 +223,14 @@ struct zpci_dev {
>  	spinlock_t dom_lock;		/* protect s390_domain change */
>  };
> =20
> +static inline u32 zdev_fh(struct zpci_dev *zdev)
> +{
> +	return READ_ONCE(zdev->_fh);
> +}
> +
>  static inline bool zdev_enabled(struct zpci_dev *zdev)
>  {
> -	return (zdev->fh & (1UL << 31)) ? true : false;
> +	return (zdev_fh(zdev) & (1UL << 31)) ? true : false;
>  }
--- snip ---
> =20
> @@ -230,7 +230,7 @@ int zpci_fmb_disable_device(struct zpci_dev *zdev)
> =20
>  static int zpci_cfg_load(struct zpci_dev *zdev, int offset, u32 *val, u8=
 len)
>  {
> -	u64 req =3D ZPCI_CREATE_REQ(zdev->fh, ZPCI_PCIAS_CFGSPC, len);
> +	u64 req =3D ZPCI_CREATE_REQ(zdev_fh(zdev), ZPCI_PCIAS_CFGSPC, len);
>  	int rc =3D -ENODEV;
>  	u64 data;

Sashiko notes that this can use a stale handle. This is accepted
behavior. The s390 PCI load/store instructions here and also via the
iomap will gracefully handle a stale handle and the state within Linux
can inherently be outdated by the time we do the access even if we did
the prohibitively expensive serialization to update the handle. This is
because the platform mints new handles together with e.g. surprise
unplug and then asynchronously provides the new handle to the OS via
events, so there's always a window where the handle is stale and this
is designed in.

> =20
> @@ -252,7 +252,7 @@ static int zpci_cfg_load(struct zpci_dev *zdev, int o=
ffset, u32 *val, u8 len)
> =20
>  static int zpci_cfg_store(struct zpci_dev *zdev, int offset, u32 val, u8=
 len)
>  {
> -	u64 req =3D ZPCI_CREATE_REQ(zdev->fh, ZPCI_PCIAS_CFGSPC, len);
> +	u64 req =3D ZPCI_CREATE_REQ(zdev_fh(zdev), ZPCI_PCIAS_CFGSPC, len);
>  	int rc =3D -ENODEV;
>  	u64 data =3D val;
> =20
> @@ -306,7 +306,7 @@ static void __iomem *pci_iomap_range_fh(struct pci_de=
v *pdev, int bar,
>  	spin_lock(&zpci_iomap_lock);
>  	/* Detect overrun */
>  	WARN_ON(!++zpci_iomap_start[idx].count);
> -	zpci_iomap_start[idx].fh =3D zdev->fh;
> +	WRITE_ONCE(zpci_iomap_start[idx].fh, zdev->_fh);

The above should use zdev_fh(zdev) for the read part of WRITE_ONCE().

>  	zpci_iomap_start[idx].bar =3D bar;
>  	spin_unlock(&zpci_iomap_lock);
> =20
> @@ -502,17 +502,17 @@ static void zpci_do_update_iomap_fh(struct zpci_dev=
 *zdev, u32 fh)
>  		idx =3D zdev->bars[bar].map_idx;
>  		if (!zpci_iomap_start[idx].count)
>  			continue;
> -		WRITE_ONCE(zpci_iomap_start[idx].fh, zdev->fh);
> +		WRITE_ONCE(zpci_iomap_start[idx].fh, zdev->_fh);

As above this should use zdev_fh(zdev) for the read part of
WRITE_ONCE().

>  	}
>  	spin_unlock(&zpci_iomap_lock);
>  }
> =20

Thanks for working on this.

Warm regards,
Niklas
