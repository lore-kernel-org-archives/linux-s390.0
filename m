Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798051675;
	b=tpUijY+mYvlyTIU5HVpLtbMpDXHEe9Nq/tnq8AYl1InWdo+d6Tr8q7wC1eyNn4Z3OMJn
	 Uvyi/Dt0YIV4LbJHihnu8Cs/42n38r+MNA1ZhFj0/29Ea4fd/20KXmT+UZDiRcxk0d9og
	 EX6eRyzARP+Kiwuen/amCw10aSqPYa1u80MnAyv/1TMhgL8pnh+puBLQnCmbEhmhKg5YU
	 hsvU3n3C2SF5nHIh1P7nijHZeFZIkgIKA9dcIagCwSQNdafMSjvKI8P94QG4Q/DPDiT4d
	 4OdQWrE6kOScWCxYEJRdpx8qvTmRuCbqUtfaUD5xE1FWEsN8nek6v9JwE+adrMJ5OQQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798051675;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=HO+jye74ZrhTqa6xXJeojw4Xaqu3anUbmxrMQou7lZ0=;
	b=rj2Kp6+gZYK4o1jAal/SFA0N6XnVZgYzHDcG2pjprDQYJlqT3SxVWTbJ2JmYTcXbvYdZ
	 vNK0H0nT5X19gr/QyS0WMrw6pC2KePy680VUxPb8fuPV/aikLh8ftzxCBH39/Ngnjkxmj
	 hrFumt7ozUrDoECNbhSCDOFxupTjfHTBTm+Z7xb/IsrgD997FD82X9Ly9IdE9LtvDrEWg
	 hecQ29LitFIl8KRTlmfT/NiZa2XyfRFpQuaabiPdvGitN5/Cc2t+9V3F13Y4luLBaVKPe
	 CcSS9sECJAI7BvaqY9SXfbKNK3g8DsEnUdWjs6wgb+SfDFJswF63CeVfGpKaYYzE/Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gQ8LuR8x;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D25B5606A31A
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:47:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D25B5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=gQ8LuR8x
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNG0MHw3978955
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:47:53 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=HO+jye
	74ZrhTqa6xXJeojw4Xaqu3anUbmxrMQou7lZ0=; b=gQ8LuR8x6AhJmgfC4U+Sg4
	/CXh7WzKO+ERL+6hJMngjXljUV4cXwTVcEPsUYLBGwta2smNWbe8WKl/6uzSx77P
	ygiNDIV++ii9deHzQ7ZpGlJEgZAUdMXNISwuVcBpgpvM1v6zLFxSePoMTnYlxxOQ
	lQQ9xhoxZ9lMVvmwgiX1chcf4fVlj98LpsBmYxNffEXt749wTzrkxgQC0o/tQ9Yu
	KgkMe4oHiAfqmrPdYFHuQXM+VLjASQuyNnGM9ZTUetwrpIh0Lp7NIXcvJkyQG3BR
	Hcnyr7oGOnTgA7b3tYZ+aDNLWjlzc/AQCgQZadMXNHCcXeBNP2EJlVgosUP7/NUg
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jnkmkk7aa-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:47:53 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BNFpW5D2387463
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:47:52 GMT
Received: from smtprelay07.wdc07v.mail.ibm.com ([172.16.1.74])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jqswtmmyg-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Wed, 23 Dec 2026 18:47:52 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com [10.241.53.105])
	by smtprelay07.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BNIlpiJ6488788
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 23 Dec 2026 18:47:51 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id CFF9B58055;
	Wed, 23 Dec 2026 18:47:50 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 2560758043;
	Wed, 23 Dec 2026 18:47:50 +0000 (GMT)
Received: from [9.61.250.97] (unknown [9.61.250.97])
	by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed, 23 Dec 2026 18:47:50 +0000 (GMT)
Message-ID: <d12d713f-7801-40c3-b5b3-da4192277fb8@linux.ibm.com>
Date: Wed, 23 Dec 2026 10:47:49 -0800
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/4] s390/pci: Use READ_ONCE/WRITE_ONCE for function
 handle accesses
To: linux-s390@vger.kernel.org
Cc: agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, gbayer@linux.ibm.com, schnelle@linux.ibm.com,
        bblock@linux.ibm.com
References: <20261223181520.839-1-alifm@linux.ibm.com>
 <20261223181520.839-4-alifm@linux.ibm.com>
Content-Language: en-US
From: Farhan Ali <alifm@linux.ibm.com>
In-Reply-To: <20261223181520.839-4-alifm@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-GUID: -ShNETGkqW8iY8Qet_C49hN6J4MjvJiJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIzMDA3MSBTYWx0ZWRfX00XVoxLhkZ4L
 k5q1JLcZP3nPMt6ijwEO9iD56KUoqaMPjdTFVo735x7QQfdb+TZadt2IaN2ztn9ce2Hir8wB1Od
 cHqxNdHNPTtE2vmu1janbbCPxLQUl4k=
X-Proofpoint-ORIG-GUID: -ShNETGkqW8iY8Qet_C49hN6J4MjvJiJ
X-Authority-Analysis: v=2.4 cv=W5mtxhWk c=1 sm=1 tr=0 ts=6b2c1759 cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=HhXzOj-ldQMkHcvyC9YA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIzMDA3MSBTYWx0ZWRfX+SrCUWlIjFK2
 1blCSZcfGTpshIAEWAt0tD5L/QsiZT/bbVzBGifmKpaZJsSH+5a81r2cAeG6EsFNW8CfocsCYFM
 SIdjO3g+zaVzM5NndZTpe3tNsy2PpCBudBtwQFl2n4cE4CxmxZ6s5J+9P3U0Nz6Sxobcu7iQyey
 81som9UfTAJebqDl/vvunjuLRksjg0nNgbkvXYvGIsgGT58owhBpc5A74YhHsU8gMQ/ot6YqnVT
 ebG1ufKZsE7WqaSEt9Cqgw++hPH0szRVMRMzuMAMUZ7j0AeL/zbyySKt7T9LLn4uIZ+MVJt0fP/
 mxJ5mSZJvehedBOupW/GWoY3Onh5OU9GFu+ESkwaM+BHHato9yI85/+CYFmLOhZF+5aB9zXZB9j
 Y0kU8+6UcYARcEChS5Nxm/35lBfXO9R/rDHOmsYm9XO2/J9yKMobWG0zeWHzpaReIYujwWvPAAb
 CP9s5lkrZoRVfbtFpGw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-23_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 clxscore=1015 impostorscore=0 priorityscore=1501 malwarescore=0
 adultscore=0 lowpriorityscore=0 spamscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612230071


On 12/23/2026 10:15 AM, Farhan Ali wrote:
> The function handle is updated by zpci_update_fh() under state_lock, but
> many readers (config space, MSI, IOMMU flush, FMB, sysfs) run without it.
> Using plain loads can lead to undefined behavior.
>
> Add a zdev_fh() accessor using READ_ONCE() and use it for lockless
> readers. Pair it with WRITE_ONCE() in zpci_update_fh().
>
> Suggested-by: Niklas Schnelle <schnelle@linux.ibm.com>
> Signed-off-by: Farhan Ali <alifm@linux.ibm.com>
> ---
>   arch/s390/include/asm/pci.h        |  9 +++++--
>   arch/s390/kvm/s390/pci.c           |  6 ++---
>   arch/s390/pci/pci.c                | 38 +++++++++++++++---------------
>   arch/s390/pci/pci_clp.c            |  4 ++--
>   arch/s390/pci/pci_event.c          |  2 +-
>   arch/s390/pci/pci_insn.c           |  2 +-
>   arch/s390/pci/pci_irq.c            |  8 +++----
>   arch/s390/pci/pci_report.c         |  2 +-
>   arch/s390/pci/pci_sysfs.c          | 11 +++++++--
>   drivers/iommu/s390-iommu.c         |  6 ++---
>   drivers/pci/hotplug/s390_pci_hpc.c |  2 +-
>   drivers/s390/net/ism.h             |  6 ++---
>   drivers/vfio/pci/ism/main.c        |  4 ++--
>   drivers/vfio/pci/vfio_pci_zdev.c   |  2 +-
>   14 files changed, 57 insertions(+), 45 deletions(-)
>
> diff --git a/arch/s390/include/asm/pci.h b/arch/s390/include/asm/pci.h
> index 12997a06973f..240e1db56704 100644
> --- a/arch/s390/include/asm/pci.h
> +++ b/arch/s390/include/asm/pci.h
> @@ -156,7 +156,7 @@ struct zpci_dev {
>   	struct mutex state_lock;	/* protect state changes */
>   	enum zpci_state state;
>   	u32		fid;		/* function ID, used by sclp */
> -	u32		fh;		/* function handle, used by insn's */
> +	u32		_fh;		/* function handle, used by insn's. */
>   	u32		gisa;		/* GISA designation for passthrough */
>   	u16		vfn;		/* virtual function number */
>   	u16		pchid;		/* physical channel ID */
> @@ -225,9 +225,14 @@ struct zpci_dev {
>   	spinlock_t dom_lock;		/* protect s390_domain change */
>   };
>   
> +static inline u32 zdev_fh(struct zpci_dev *zdev)
> +{
> +	return READ_ONCE(zdev->_fh);
> +}
> +
>   static inline bool zdev_enabled(struct zpci_dev *zdev)
>   {
> -	return (zdev->fh & (1UL << 31)) ? true : false;
> +	return (zdev_fh(zdev) & (1UL << 31)) ? true : false;
>   }
>   
>   extern const struct attribute_group zpci_attr_group;
> diff --git a/arch/s390/kvm/s390/pci.c b/arch/s390/kvm/s390/pci.c
> index d79bd3bdc68e..d647875b4817 100644
> --- a/arch/s390/kvm/s390/pci.c
> +++ b/arch/s390/kvm/s390/pci.c
> @@ -157,7 +157,7 @@ int kvm_s390_pci_aen_init(u8 nisc)
>   /* Modify PCI: Register floating adapter interruption forwarding */
>   static int kvm_zpci_set_airq(struct zpci_dev *zdev)
>   {
> -	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_REG_INT);
> +	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_REG_INT);
>   	struct zpci_fib fib = {};
>   	u8 status;
>   
> @@ -176,7 +176,7 @@ static int kvm_zpci_set_airq(struct zpci_dev *zdev)
>   /* Modify PCI: Unregister floating adapter interruption forwarding */
>   static int kvm_zpci_clear_airq(struct zpci_dev *zdev)
>   {
> -	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_DEREG_INT);
> +	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_DEREG_INT);
>   	struct zpci_fib fib = {};
>   	u8 cc, status;
>   
> @@ -653,7 +653,7 @@ static struct zpci_dev *get_zdev_from_kvm_by_fh(struct kvm *kvm, u32 fh)
>   
>   	spin_lock(&kvm->arch.kzdev_list_lock);
>   	list_for_each_entry(kzdev, &kvm->arch.kzdev_list, entry) {
> -		if (kzdev->zdev->fh == fh) {
> +		if (zdev_fh(kzdev->zdev) == fh) {
>   			zdev = kzdev->zdev;
>   			break;
>   		}
> diff --git a/arch/s390/pci/pci.c b/arch/s390/pci/pci.c
> index 06241fd9a475..c87afe29a94f 100644
> --- a/arch/s390/pci/pci.c
> +++ b/arch/s390/pci/pci.c
> @@ -128,7 +128,7 @@ EXPORT_SYMBOL_GPL(pci_proc_domain);
>   int zpci_register_ioat(struct zpci_dev *zdev, u8 dmaas,
>   		       u64 base, u64 limit, u64 iota, u8 *status)
>   {
> -	u64 req = ZPCI_CREATE_REQ(zdev->fh, dmaas, ZPCI_MOD_FC_REG_IOAT);
> +	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), dmaas, ZPCI_MOD_FC_REG_IOAT);
>   	struct zpci_fib fib = {0};
>   	u8 cc;
>   
> @@ -150,7 +150,7 @@ EXPORT_SYMBOL_GPL(zpci_register_ioat);
>   /* Modify PCI: Unregister I/O address translation parameters */
>   int zpci_unregister_ioat(struct zpci_dev *zdev, u8 dmaas)
>   {
> -	u64 req = ZPCI_CREATE_REQ(zdev->fh, dmaas, ZPCI_MOD_FC_DEREG_IOAT);
> +	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), dmaas, ZPCI_MOD_FC_DEREG_IOAT);
>   	struct zpci_fib fib = {0};
>   	u8 cc, status;
>   
> @@ -195,7 +195,7 @@ EXPORT_SYMBOL_GPL(zpci_fmb_request_off);
>   /* Modify PCI: Set PCI function measurement parameters */
>   int zpci_fmb_enable(struct zpci_dev *zdev)
>   {
> -	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_SET_MEASURE);
> +	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_SET_MEASURE);
>   	struct zpci_iommu_ctrs *ctrs;
>   	struct zpci_fib fib = {0};
>   	unsigned long flags;
> @@ -242,7 +242,7 @@ int zpci_fmb_enable(struct zpci_dev *zdev)
>   /* Modify PCI: Disable PCI function measurement */
>   int zpci_fmb_disable(struct zpci_dev *zdev)
>   {
> -	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_SET_MEASURE);
> +	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_SET_MEASURE);
>   	struct zpci_fib fib = {0};
>   	u8 cc, status;
>   
> @@ -267,7 +267,7 @@ int zpci_fmb_disable(struct zpci_dev *zdev)
>   
>   static int zpci_cfg_load(struct zpci_dev *zdev, int offset, u32 *val, u8 len)
>   {
> -	u64 req = ZPCI_CREATE_REQ(zdev->fh, ZPCI_PCIAS_CFGSPC, len);
> +	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), ZPCI_PCIAS_CFGSPC, len);
>   	int rc = -ENODEV;
>   	u64 data;
>   
> @@ -289,7 +289,7 @@ static int zpci_cfg_load(struct zpci_dev *zdev, int offset, u32 *val, u8 len)
>   
>   static int zpci_cfg_store(struct zpci_dev *zdev, int offset, u32 val, u8 len)
>   {
> -	u64 req = ZPCI_CREATE_REQ(zdev->fh, ZPCI_PCIAS_CFGSPC, len);
> +	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), ZPCI_PCIAS_CFGSPC, len);
>   	int rc = -ENODEV;
>   	u64 data = val;
>   
> @@ -343,7 +343,7 @@ static void __iomem *pci_iomap_range_fh(struct pci_dev *pdev, int bar,
>   	spin_lock(&zpci_iomap_lock);
>   	/* Detect overrun */
>   	WARN_ON(!++zpci_iomap_start[idx].count);
> -	zpci_iomap_start[idx].fh = zdev->fh;
> +	WRITE_ONCE(zpci_iomap_start[idx].fh, zdev_fh(zdev));
>   	zpci_iomap_start[idx].bar = bar;
>   	spin_unlock(&zpci_iomap_lock);
>   
> @@ -528,7 +528,7 @@ static void zpci_free_iomap(struct zpci_dev *zdev, int entry)
>   	spin_unlock(&zpci_iomap_lock);
>   }
>   
> -static void zpci_do_update_iomap_fh(struct zpci_dev *zdev, u32 fh)
> +static void zpci_do_update_iomap_fh(struct zpci_dev *zdev)
>   {
>   	int bar, idx;
>   
> @@ -539,17 +539,17 @@ static void zpci_do_update_iomap_fh(struct zpci_dev *zdev, u32 fh)
>   		idx = zdev->bars[bar].map_idx;
>   		if (!zpci_iomap_start[idx].count)
>   			continue;
> -		WRITE_ONCE(zpci_iomap_start[idx].fh, zdev->fh);
> +		WRITE_ONCE(zpci_iomap_start[idx].fh, zdev_fh(zdev));
>   	}
>   	spin_unlock(&zpci_iomap_lock);
>   }
>   
>   void zpci_update_fh(struct zpci_dev *zdev, u32 fh)
>   {
> -	if (!fh || zdev->fh == fh)
> +	if (!fh || zdev_fh(zdev) == fh)
>   		return;
>   
> -	zdev->fh = fh;
> +	WRITE_ONCE(zdev->_fh, fh);
>   
>   	if (!zdev_enabled(zdev)) {
>   		mutex_lock(&zdev->fmb_lock);
> @@ -560,7 +560,7 @@ void zpci_update_fh(struct zpci_dev *zdev, u32 fh)
>   	if (zpci_use_mio(zdev))
>   		return;
>   	if (zdev->has_resources && zdev_enabled(zdev))
> -		zpci_do_update_iomap_fh(zdev, fh);
> +		zpci_do_update_iomap_fh(zdev);
>   }
>   
>   static struct resource *__alloc_res(struct zpci_dev *zdev, unsigned long start,
> @@ -752,7 +752,7 @@ void zpci_free_domain(int domain)
>   
>   int zpci_enable_device(struct zpci_dev *zdev)
>   {
> -	u32 fh = zdev->fh;
> +	u32 fh = zdev_fh(zdev);
>   	int rc = 0;
>   
>   	if (clp_enable_fh(zdev, &fh, ZPCI_NR_DMA_SPACES))
> @@ -794,7 +794,7 @@ EXPORT_SYMBOL_GPL(zpci_reenable_device);
>   
>   int zpci_disable_device(struct zpci_dev *zdev)
>   {
> -	u32 fh = zdev->fh;
> +	u32 fh = zdev_fh(zdev);
>   	int cc, rc = 0;
>   
>   	cc = clp_disable_fh(zdev, &fh);
> @@ -845,7 +845,7 @@ int zpci_hot_reset_device(struct zpci_dev *zdev)
>   	int rc;
>   
>   	lockdep_assert_held(&zdev->state_lock);
> -	zpci_dbg(3, "rst fid:%x, fh:%x\n", zdev->fid, zdev->fh);
> +	zpci_dbg(3, "rst fid:%x, fh:%x\n", zdev->fid, zdev_fh(zdev));
>   	if (zdev_enabled(zdev)) {
>   		/* Disables device access, DMAs and IRQs (reset state) */
>   		rc = zpci_disable_device(zdev);
> @@ -888,7 +888,7 @@ struct zpci_dev *zpci_create_device(u32 fid, u32 fh, enum zpci_state state)
>   
>   	/* FID and Function Handle are the static/dynamic identifiers */
>   	zdev->fid = fid;
> -	zdev->fh = fh;
> +	zpci_update_fh(zdev, fh);

Sashiko says:

""Does this zpci_update_fh() call lock zdev->fmb_lock before it is
initialized?

zpci_create_device() allocates a zeroed zpci_dev and does not call
mutex_init(&zdev->fmb_lock) until after clp_query_pci_fn().

When __clp_add() passes a non-zero disabled handle (bit 31 clear) during
boot discovery, zpci_update_fh() takes the !zdev_enabled(zdev) branch and
locks the uninitialized fmb_lock.  This triggers mutex debugging and
lockdep warnings and can crash on PREEMPT_RT kernels.

zpci_update_fh() also checks zpci_use_mio(zdev) before clp_query_pci_fn()
has populated zdev->mio_capable.  Assigning zdev->_fh = fh directly here,
or initializing the mutexes beforehand, would avoid this.""

I think this should be a WRITE_ONCE here instead of zpci_update_fh() now that we are also disabling the FMB there. I will wait for some more reviews before sending out the next revision.

Thanks
Farhan



>   
>   	/* Query function properties and update zdev */
>   	rc = clp_query_pci_fn(zdev);
> @@ -931,7 +931,7 @@ int zpci_add_device(struct zpci_dev *zdev)
>   	int rc;
>   
>   	mutex_lock(&zpci_add_remove_lock);
> -	zpci_dbg(1, "add fid:%x, fh:%x, c:%d\n", zdev->fid, zdev->fh, zdev->state);
> +	zpci_dbg(1, "add fid:%x, fh:%x, c:%d\n", zdev->fid, zdev_fh(zdev), zdev->state);
>   	rc = zpci_init_iommu(zdev);
>   	if (rc)
>   		goto error;
> @@ -1082,7 +1082,7 @@ void zpci_release_device(struct kref *kref)
>    */
>   int zpci_clear_error_state(struct zpci_dev *zdev)
>   {
> -	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_RESET_ERROR);
> +	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_RESET_ERROR);
>   	struct zpci_fib fib = {0};
>   	u8 status;
>   	int cc;
> @@ -1109,7 +1109,7 @@ int zpci_clear_error_state(struct zpci_dev *zdev)
>    */
>   int zpci_reset_load_store_blocked(struct zpci_dev *zdev)
>   {
> -	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_RESET_BLOCK);
> +	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_RESET_BLOCK);
>   	struct zpci_fib fib = {0};
>   	u8 status;
>   	int cc;
> diff --git a/arch/s390/pci/pci_clp.c b/arch/s390/pci/pci_clp.c
> index 2d7eaf4d9d59..40e45d3bbf30 100644
> --- a/arch/s390/pci/pci_clp.c
> +++ b/arch/s390/pci/pci_clp.c
> @@ -206,7 +206,7 @@ int clp_query_pci_fn(struct zpci_dev *zdev)
>   	rrb->request.hdr.len = sizeof(rrb->request);
>   	rrb->request.hdr.cmd = CLP_QUERY_PCI_FN;
>   	rrb->response.hdr.len = sizeof(rrb->response);
> -	rrb->request.fh = zdev->fh;
> +	rrb->request.fh = zdev_fh(zdev);
>   
>   	rc = clp_req(rrb, CLP_LPS_PCI);
>   	if (!rc && rrb->response.hdr.rsp == CLP_RC_OK) {
> @@ -253,7 +253,7 @@ static int clp_set_pci_fn(struct zpci_dev *zdev, u32 *fh, u8 nr_dma_as, u8 comma
>   		rrb->request.hdr.len = sizeof(rrb->request);
>   		rrb->request.hdr.cmd = CLP_SET_PCI_FN;
>   		rrb->response.hdr.len = sizeof(rrb->response);
> -		rrb->request.fh = zdev->fh;
> +		rrb->request.fh = zdev_fh(zdev);
>   		rrb->request.oc = command;
>   		rrb->request.ndas = nr_dma_as;
>   		rrb->request.gisa = gisa;
> diff --git a/arch/s390/pci/pci_event.c b/arch/s390/pci/pci_event.c
> index d6af4015223e..08526d6b0e97 100644
> --- a/arch/s390/pci/pci_event.c
> +++ b/arch/s390/pci/pci_event.c
> @@ -422,7 +422,7 @@ static void zpci_event_reappear(struct zpci_dev *zdev)
>   	 */
>   	zdev->state = ZPCI_FN_STATE_STANDBY;
>   	zpci_zdev_get(zdev);
> -	zpci_dbg(1, "rea fid:%x, fh:%x\n", zdev->fid, zdev->fh);
> +	zpci_dbg(1, "rea fid:%x, fh:%x\n", zdev->fid, zdev_fh(zdev));
>   }
>   
>   static bool zpci_event_avail_any_device(struct zpci_ccdf_avail *ccdf)
> diff --git a/arch/s390/pci/pci_insn.c b/arch/s390/pci/pci_insn.c
> index b5b3ea11ea42..9337e28ed86f 100644
> --- a/arch/s390/pci/pci_insn.c
> +++ b/arch/s390/pci/pci_insn.c
> @@ -427,7 +427,7 @@ static inline int zpci_write_block_fh(volatile void __iomem *dst,
>   				      const void *src, unsigned long len)
>   {
>   	struct zpci_iomap_entry *entry = &zpci_iomap_start[ZPCI_IDX(dst)];
> -	u64 req = ZPCI_CREATE_REQ(entry->fh, entry->bar, len);
> +	u64 req = ZPCI_CREATE_REQ(READ_ONCE(entry->fh), entry->bar, len);
>   	u64 offset = ZPCI_OFFSET(dst);
>   
>   	return __zpci_store_block(src, req, offset);
> diff --git a/arch/s390/pci/pci_irq.c b/arch/s390/pci/pci_irq.c
> index 16ae80ed2d13..443d6a1df8e1 100644
> --- a/arch/s390/pci/pci_irq.c
> +++ b/arch/s390/pci/pci_irq.c
> @@ -31,7 +31,7 @@ static struct airq_iv **zpci_dibv;
>   /* Modify PCI: Register floating adapter interruptions */
>   static int zpci_set_airq(struct zpci_dev *zdev)
>   {
> -	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_REG_INT);
> +	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_REG_INT);
>   	struct zpci_fib fib = {0};
>   	u8 status;
>   
> @@ -50,7 +50,7 @@ static int zpci_set_airq(struct zpci_dev *zdev)
>   /* Modify PCI: Unregister floating adapter interruptions */
>   static int zpci_clear_airq(struct zpci_dev *zdev)
>   {
> -	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_DEREG_INT);
> +	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_DEREG_INT);
>   	struct zpci_fib fib = {0};
>   	u8 cc, status;
>   
> @@ -67,7 +67,7 @@ static int zpci_clear_airq(struct zpci_dev *zdev)
>   /* Modify PCI: Register CPU directed interruptions */
>   static int zpci_set_directed_irq(struct zpci_dev *zdev)
>   {
> -	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_REG_INT_D);
> +	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_REG_INT_D);
>   	struct zpci_fib fib = {0};
>   	u8 status;
>   
> @@ -82,7 +82,7 @@ static int zpci_set_directed_irq(struct zpci_dev *zdev)
>   /* Modify PCI: Unregister CPU directed interruptions */
>   static int zpci_clear_directed_irq(struct zpci_dev *zdev)
>   {
> -	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, ZPCI_MOD_FC_DEREG_INT_D);
> +	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, ZPCI_MOD_FC_DEREG_INT_D);
>   	struct zpci_fib fib = {0};
>   	u8 cc, status;
>   
> diff --git a/arch/s390/pci/pci_report.c b/arch/s390/pci/pci_report.c
> index 72ecabf7003c..a199a2ea535c 100644
> --- a/arch/s390/pci/pci_report.c
> +++ b/arch/s390/pci/pci_report.c
> @@ -153,7 +153,7 @@ int zpci_report_status(struct zpci_dev *zdev, struct pci_dev *pdev,
>   	report->data.timestamp = ktime_get_clocktai_seconds();
>   	report->data.err_log_id = ZPCI_ERR_LOG_ID_KERNEL_REPORT;
>   
> -	ret = sclp_pci_report(&report->header, zdev->fh, zdev->fid);
> +	ret = sclp_pci_report(&report->header, zdev_fh(zdev), zdev->fid);
>   	if (ret)
>   		pr_err("Reporting PCI status failed with code %d\n", ret);
>   	else
> diff --git a/arch/s390/pci/pci_sysfs.c b/arch/s390/pci/pci_sysfs.c
> index bbb76113a4d0..6fdb15365c0a 100644
> --- a/arch/s390/pci/pci_sysfs.c
> +++ b/arch/s390/pci/pci_sysfs.c
> @@ -27,7 +27,14 @@ static ssize_t name##_show(struct device *dev,				\
>   static DEVICE_ATTR_RO(name)
>   
>   zpci_attr(function_id, "0x%08x\n", fid);
> -zpci_attr(function_handle, "0x%08x\n", fh);
> +static ssize_t function_handle_show(struct device *dev,
> +				    struct device_attribute *attr, char *buf)
> +{
> +	struct zpci_dev *zdev = to_zpci(to_pci_dev(dev));
> +
> +	return sysfs_emit(buf, "0x%08x\n", zdev_fh(zdev));
> +}
> +static DEVICE_ATTR_RO(function_handle);
>   zpci_attr(pchid, "0x%04x\n", pchid);
>   zpci_attr(pfgid, "0x%02x\n", pfgid);
>   zpci_attr(vfn, "0x%04x\n", vfn);
> @@ -156,7 +163,7 @@ static ssize_t report_error_write(struct file *filp, struct kobject *kobj,
>   	if (count < (report->length + sizeof(*report)))
>   		return -EINVAL;
>   
> -	ret = sclp_pci_report(report, zdev->fh, zdev->fid);
> +	ret = sclp_pci_report(report, zdev_fh(zdev), zdev->fid);
>   
>   	return ret ? ret : count;
>   }
> diff --git a/drivers/iommu/s390-iommu.c b/drivers/iommu/s390-iommu.c
> index a280ad4f63b7..fab185223e10 100644
> --- a/drivers/iommu/s390-iommu.c
> +++ b/drivers/iommu/s390-iommu.c
> @@ -788,7 +788,7 @@ static struct iommu_device *s390_iommu_probe_device(struct device *dev)
>   
>   static int zpci_refresh_all(struct zpci_dev *zdev)
>   {
> -	return zpci_refresh_trans(zdev->fh, zdev->start_dma,
> +	return zpci_refresh_trans(zdev_fh(zdev), zdev->start_dma,
>   				  zdev->end_dma - zdev->start_dma + 1);
>   }
>   
> @@ -819,7 +819,7 @@ static void s390_iommu_iotlb_sync(struct iommu_domain *domain,
>   	rcu_read_lock();
>   	list_for_each_entry_rcu(zdev, &s390_domain->devices, iommu_list) {
>   		atomic64_inc(&s390_domain->ctrs.sync_rpcits);
> -		zpci_refresh_trans(zdev->fh, gather->start, size);
> +		zpci_refresh_trans(zdev_fh(zdev), gather->start, size);
>   	}
>   	rcu_read_unlock();
>   }
> @@ -836,7 +836,7 @@ static int s390_iommu_iotlb_sync_map(struct iommu_domain *domain,
>   		if (!zdev->tlb_refresh)
>   			continue;
>   		atomic64_inc(&s390_domain->ctrs.sync_map_rpcits);
> -		ret = zpci_refresh_trans(zdev->fh, iova, size);
> +		ret = zpci_refresh_trans(zdev_fh(zdev), iova, size);
>   		/*
>   		 * let the hypervisor discover invalidated entries
>   		 * allowing it to free IOVAs and unpin pages
> diff --git a/drivers/pci/hotplug/s390_pci_hpc.c b/drivers/pci/hotplug/s390_pci_hpc.c
> index b0627623cea7..88973f5c2192 100644
> --- a/drivers/pci/hotplug/s390_pci_hpc.c
> +++ b/drivers/pci/hotplug/s390_pci_hpc.c
> @@ -38,7 +38,7 @@ static int enable_slot(struct hotplug_slot *hotplug_slot)
>   		goto out;
>   	zdev->state = ZPCI_FN_STATE_CONFIGURED;
>   
> -	rc = zpci_scan_configured_device(zdev, zdev->fh);
> +	rc = zpci_scan_configured_device(zdev, zdev_fh(zdev));
>   out:
>   	mutex_unlock(&zdev->state_lock);
>   	return rc;
> diff --git a/drivers/s390/net/ism.h b/drivers/s390/net/ism.h
> index 08d17956cb36..a1c7eb1d0235 100644
> --- a/drivers/s390/net/ism.h
> +++ b/drivers/s390/net/ism.h
> @@ -244,7 +244,7 @@ static inline void __ism_read_cmd(struct ism_dev *ism, void *data,
>   				  unsigned long offset, unsigned long len)
>   {
>   	struct zpci_dev *zdev = to_zpci(ism->pdev);
> -	u64 req = ZPCI_CREATE_REQ(zdev->fh, 2, 8);
> +	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 2, 8);
>   
>   	while (len > 0) {
>   		__zpci_load(data, req, offset);
> @@ -258,7 +258,7 @@ static inline void __ism_write_cmd(struct ism_dev *ism, void *data,
>   				   unsigned long offset, unsigned long len)
>   {
>   	struct zpci_dev *zdev = to_zpci(ism->pdev);
> -	u64 req = ZPCI_CREATE_REQ(zdev->fh, 2, len);
> +	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 2, len);
>   
>   	if (len)
>   		__zpci_store_block(data, req, offset);
> @@ -268,7 +268,7 @@ static inline int __ism_move(struct ism_dev *ism, u64 dmb_req, void *data,
>   			     unsigned int size)
>   {
>   	struct zpci_dev *zdev = to_zpci(ism->pdev);
> -	u64 req = ZPCI_CREATE_REQ(zdev->fh, 0, size);
> +	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), 0, size);
>   
>   	return __zpci_store_block(data, req, dmb_req);
>   }
> diff --git a/drivers/vfio/pci/ism/main.c b/drivers/vfio/pci/ism/main.c
> index cce3bdf1f070..2ad48ba60c3e 100644
> --- a/drivers/vfio/pci/ism/main.c
> +++ b/drivers/vfio/pci/ism/main.c
> @@ -26,7 +26,7 @@
>   		u##size val;                                                  \
>   		int ret;                                                      \
>   									      \
> -		req = ZPCI_CREATE_REQ(READ_ONCE(zdev->fh), bar, sizeof(val)); \
> +		req = ZPCI_CREATE_REQ(zdev_fh(zdev), bar, sizeof(val)); \
>   		ret = __zpci_load(&tmp, req, off);                            \
>   		if (ret)                                                      \
>   			return ret;                                           \
> @@ -148,7 +148,7 @@ static ssize_t ism_vfio_pci_do_io_w(struct vfio_pci_core_device *vdev,
>   		goto out_free;
>   	}
>   
> -	req = ZPCI_CREATE_REQ(READ_ONCE(zdev->fh), bar, count);
> +	req = ZPCI_CREATE_REQ(zdev_fh(zdev), bar, count);
>   	ret = __zpci_store_block(data, req, off);
>   	if (ret)
>   		goto out_free;
> diff --git a/drivers/vfio/pci/vfio_pci_zdev.c b/drivers/vfio/pci/vfio_pci_zdev.c
> index 0584fbaf8755..bf10689e2a2a 100644
> --- a/drivers/vfio/pci/vfio_pci_zdev.c
> +++ b/drivers/vfio/pci/vfio_pci_zdev.c
> @@ -32,7 +32,7 @@ static int zpci_base_cap(struct zpci_dev *zdev, struct vfio_info_cap *caps)
>   		.fmb_length = zdev->fmb_length,
>   		.pft = zdev->pft,
>   		.gid = zdev->pfgid,
> -		.fh = zdev->fh,
> +		.fh = zdev_fh(zdev),
>   		.ccdf_err_length = sizeof(struct zpci_ccdf_err)
>   	};
>   
