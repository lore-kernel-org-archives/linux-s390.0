Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797965867;
	b=S+n9kIpbTciCCkibXKsgCJjmkyG37tZ5YUUUdxYfYQRikuaFRY7F10XKr9iksf2r1knW
	 cn/YYnjsRrUxAwglKsx7p0qtfF980D32FSfNGVyy+9EHXZ4wFSyt70eIrv9j1vwfS0tYk
	 mRRMGKadIhLEQg42Aff22W6zIqG2rXsDPoQATUEqBQXX6QFQb68G+QjjCipCLhAcpXuR+
	 foSjHikA4KuuxZRwqbcvly/OwFzVAR/w7nC/tCABjUNa18mjDO1QC3XeZ8E/a3/2aQ/d0
	 0Opn9/picIabsiokSYmVosAHNP5hZv2HHOykXSS1+lhTHSCRjfYGbuWABymkKErUsgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797965867;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=OJiOx15qB66mN+9mY1np8b9lGhIa8EYBqvOMrKQd4EM=;
	b=hLDpEQY162MKciPN3+Zzr2FZIFtwD4SRw/vErifFncFrJH3qVQNCTepqJAh1lLt4CTGt
	 8rxxupXAC7W8EMlkkpSnujs83007SmpWq9X53dm4KG19Fyo/p/AzT5uR1pDivx32pwqi8
	 hY0zS240LXKZehbgDO7+y/WHvxo7aOxc80lLXgH+cgwfkwl84oIhprOw9TwF/PVJypdAz
	 YEvPlojMe5kSZar8wUcGJ51d5AssCOOM8henXXFlOhZfwDSUH9vr4DZaT5Da8JWww4GqI
	 Lb0R3xXEB0dWx1mcOvC/nwG4Z+QTdRB7SRAfKWJ8gnVRmfSxIKLwDsFnhYL8zoymjpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NX1SJPme;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8AD7606A31A
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 18:57:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8AD7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=NX1SJPme
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMIUgsk4141602
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 18:57:45 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=OJiOx1
	5qB66mN+9mY1np8b9lGhIa8EYBqvOMrKQd4EM=; b=NX1SJPme/ARvL+fwYBcOov
	4R9W0+BN/5vUJ4/1co35S6nhce1dBdmH/03CX97cLBGWM/8FcQZ8OCirqysrUEWC
	2u0cisvj7wJQfB2SOky1FxUlUEmn7AncbUfYjMrxF/53kXLQGJPD+0dZjnxC06L9
	ifneJRwzSkZi9VhXKiN6phurzc1a1YtWtZjrkB94l1GZwpGodYyoiIz8eFTUHk4E
	rDBnqNpi+si78U7bYxanMAKszUpUlbmZgVtA936RoR0BmdmWWYJwH97Mf8+ad+1w
	W4D0uIxxbdb4nzTHX26RzoGa8eISSBKvMHt/MdToEy4S5X2pBOS2PguSDA62BqFw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jp2sfvf2h-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 18:57:45 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMIYMtm413429
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 18:57:44 GMT
Received: from smtprelay05.dal12v.mail.ibm.com ([172.16.1.7])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jp4mvhx1d-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT)
	for <linux-s390@vger.kernel.org>; Tue, 22 Dec 2026 18:57:44 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (smtpav05.wdc07v.mail.ibm.com [10.39.53.232])
	by smtprelay05.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BMIvhfY23790130
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 22 Dec 2026 18:57:43 GMT
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E628B58053;
	Tue, 22 Dec 2026 18:57:42 +0000 (GMT)
Received: from smtpav05.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 10E2C58065;
	Tue, 22 Dec 2026 18:57:42 +0000 (GMT)
Received: from [9.61.249.75] (unknown [9.61.249.75])
	by smtpav05.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Tue, 22 Dec 2026 18:57:41 +0000 (GMT)
Message-ID: <95effd60-fb8c-4088-8c89-fc76bc756127@linux.ibm.com>
Date: Tue, 22 Dec 2026 10:57:38 -0800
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
Subject: Re: [PATCH v1 3/4] s390/pci: Use READ_ONCE/WRITE_ONCE for function
 handle accesses
To: Niklas Schnelle <schnelle@linux.ibm.com>, linux-s390@vger.kernel.org
Cc: agordeev@linux.ibm.com, gor@linux.ibm.com, hca@linux.ibm.com,
        mjrosato@linux.ibm.com, gbayer@linux.ibm.com, bblock@linux.ibm.com
References: <20261221175948.925-1-alifm@linux.ibm.com>
 <20261221175948.925-4-alifm@linux.ibm.com>
 <15d12438e2425b881f5dc30bb2f37685e463280c.camel@linux.ibm.com>
Content-Language: en-US
From: Farhan Ali <alifm@linux.ibm.com>
In-Reply-To: <15d12438e2425b881f5dc30bb2f37685e463280c.camel@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-ORIG-GUID: fWeZNTSX0KrEqnh_ybJ1CU2IVTs8sP0U
X-Proofpoint-GUID: fWeZNTSX0KrEqnh_ybJ1CU2IVTs8sP0U
X-Authority-Analysis: v=2.4 cv=frBJ914f c=1 sm=1 tr=0 ts=6b2ac829 cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VnNF1IyMAAAA:8
 a=xRRXOChW78bRaGgVfnMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1NyBTYWx0ZWRfX7FbfAH8yxihH
 +VehfWqXDkJELMdOZZwhmVH/cf85FJHMtomJCc2sLH6/ZwGenq7+Krt7e2LdDbwawzsPDo706n6
 vbTVUzoVd7az47aP3LrRMwnyEzGEmuo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1NyBTYWx0ZWRfX6CCXvFjD1F3K
 fB8arDCBCtusr+LiHlyMbTJFTi5wHuHFIEbd0AaJdT702NfoWgBBYf8nU8YPo6qIN7PSh0bbxpu
 gszIOHYpzqQG0ALrj1oFEzqlSPBpEW4im6OOIIKhddpNa5Nsj0AYfRGmrrov8HOOZiJGnW1t+mb
 BSXF+NFbUD2dBDX+R/V22xFwm1NDIKIHhjnk/QfTGQrasmP+/DnesYqQfzDGlHhAIOlkDkQkhzx
 RrQVFGZbWDl0PWQc3CswSZf2cL4kQspFgeGy97JlIjIoaphW/sk+cHrqMh8n4dCZlO4pTKhZMuT
 fT5wRk4l11SB+ZwfCivBowZ2xH2nRR27/vpkcRQnkABL1q1hzGzvS4asfbyeZDUJkOHW9kdu0yJ
 iguD6tThuWzW3uJZgk6bCYsT8ihWIMpSZQVyyl6qYZocTtnsSRSJghl2LaELyfKQxIcoJv5SNnc
 HUGCdnPE0RObm5ESFGg==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_06,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 suspectscore=0 adultscore=0 malwarescore=0 bulkscore=0
 impostorscore=0 lowpriorityscore=0 phishscore=0 clxscore=1015
 priorityscore=1501 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220057


On 12/22/2026 1:42 AM, Niklas Schnelle wrote:
> On Mon, 2026-12-21 at 09:59 -0800, Farhan Ali wrote:
>> The function handle is updated by zpci_update_fh() under state_lock, but
>> many readers (config space, MSI, IOMMU flush, FMB, sysfs) run without it.
>> Using plain loads can lead to undefined behavior.
>>
>> Add a zdev_fh() accessor using READ_ONCE() and use it for lockless
>> readers. Pair it with WRITE_ONCE() in zpci_update_fh().
>>
>> Suggested-by: Niklas Schnelle <schnelle@linux.ibm.com>
>> Signed-off-by: Farhan Ali <alifm@linux.ibm.com>
>> ---
>>   arch/s390/include/asm/pci.h        |  9 ++++++--
>>   arch/s390/kvm/s390/pci.c           |  6 +++---
>>   arch/s390/pci/pci.c                | 34 +++++++++++++++---------------
>>   arch/s390/pci/pci_clp.c            |  4 ++--
>>   arch/s390/pci/pci_event.c          |  2 +-
>>   arch/s390/pci/pci_insn.c           |  2 +-
>>   arch/s390/pci/pci_irq.c            |  8 +++----
>>   arch/s390/pci/pci_sysfs.c          | 11 ++++++++--
>>   drivers/iommu/s390-iommu.c         |  6 +++---
>>   drivers/pci/hotplug/s390_pci_hpc.c |  2 +-
>>   drivers/s390/net/ism.h             |  6 +++---
>>   drivers/vfio/pci/vfio_pci_zdev.c   |  2 +-
>>   12 files changed, 52 insertions(+), 40 deletions(-)
>>
>> diff --git a/arch/s390/include/asm/pci.h b/arch/s390/include/asm/pci.h
>> index 1ae90020d97b..bf326329ed0a 100644
>> --- a/arch/s390/include/asm/pci.h
>> +++ b/arch/s390/include/asm/pci.h
>> @@ -156,7 +156,7 @@ struct zpci_dev {
>>   	struct mutex state_lock;	/* protect state changes */
>>   	enum zpci_state state;
>>   	u32		fid;		/* function ID, used by sclp */
>> -	u32		fh;		/* function handle, used by insn's */
>> +	u32		_fh;		/* function handle, used by insn's. */
> As also noticed by Sashiko with this but not patch 4 applied there is a
> missed conversion and thus compilation failure:
>
> arch/s390/pci/pci_report.c:156:47: error: no member named 'fh' in 'struct zpci_dev'
>    156 |         ret = sclp_pci_report(&report->header, zdev->fh, zdev->fid);
>        |                                                ~~~~  ^
>
> This is then fixed in patch 4 but for bisectability we need it here already.

Ugh... yup I missed this while doing the fixups. Will fix this.


>
>>   	u32		gisa;		/* GISA designation for passthrough */
>>   	u16		vfn;		/* virtual function number */
>>   	u16		pchid;		/* physical channel ID */
>> @@ -223,9 +223,14 @@ struct zpci_dev {
>>   	spinlock_t dom_lock;		/* protect s390_domain change */
>>   };
>>   
>> +static inline u32 zdev_fh(struct zpci_dev *zdev)
>> +{
>> +	return READ_ONCE(zdev->_fh);
>> +}
>> +
>>   static inline bool zdev_enabled(struct zpci_dev *zdev)
>>   {
>> -	return (zdev->fh & (1UL << 31)) ? true : false;
>> +	return (zdev_fh(zdev) & (1UL << 31)) ? true : false;
>>   }
> --- snip ---
>>   
>> @@ -230,7 +230,7 @@ int zpci_fmb_disable_device(struct zpci_dev *zdev)
>>   
>>   static int zpci_cfg_load(struct zpci_dev *zdev, int offset, u32 *val, u8 len)
>>   {
>> -	u64 req = ZPCI_CREATE_REQ(zdev->fh, ZPCI_PCIAS_CFGSPC, len);
>> +	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), ZPCI_PCIAS_CFGSPC, len);
>>   	int rc = -ENODEV;
>>   	u64 data;
> Sashiko notes that this can use a stale handle. This is accepted
> behavior. The s390 PCI load/store instructions here and also via the
> iomap will gracefully handle a stale handle and the state within Linux
> can inherently be outdated by the time we do the access even if we did
> the prohibitively expensive serialization to update the handle. This is
> because the platform mints new handles together with e.g. surprise
> unplug and then asynchronously provides the new handle to the OS via
> events, so there's always a window where the handle is stale and this
> is designed in.
>
>>   
>> @@ -252,7 +252,7 @@ static int zpci_cfg_load(struct zpci_dev *zdev, int offset, u32 *val, u8 len)
>>   
>>   static int zpci_cfg_store(struct zpci_dev *zdev, int offset, u32 val, u8 len)
>>   {
>> -	u64 req = ZPCI_CREATE_REQ(zdev->fh, ZPCI_PCIAS_CFGSPC, len);
>> +	u64 req = ZPCI_CREATE_REQ(zdev_fh(zdev), ZPCI_PCIAS_CFGSPC, len);
>>   	int rc = -ENODEV;
>>   	u64 data = val;
>>   
>> @@ -306,7 +306,7 @@ static void __iomem *pci_iomap_range_fh(struct pci_dev *pdev, int bar,
>>   	spin_lock(&zpci_iomap_lock);
>>   	/* Detect overrun */
>>   	WARN_ON(!++zpci_iomap_start[idx].count);
>> -	zpci_iomap_start[idx].fh = zdev->fh;
>> +	WRITE_ONCE(zpci_iomap_start[idx].fh, zdev->_fh);
> The above should use zdev_fh(zdev) for the read part of WRITE_ONCE().
Ack, will fix.
>
>>   	zpci_iomap_start[idx].bar = bar;
>>   	spin_unlock(&zpci_iomap_lock);
>>   
>> @@ -502,17 +502,17 @@ static void zpci_do_update_iomap_fh(struct zpci_dev *zdev, u32 fh)
>>   		idx = zdev->bars[bar].map_idx;
>>   		if (!zpci_iomap_start[idx].count)
>>   			continue;
>> -		WRITE_ONCE(zpci_iomap_start[idx].fh, zdev->fh);
>> +		WRITE_ONCE(zpci_iomap_start[idx].fh, zdev->_fh);
> As above this should use zdev_fh(zdev) for the read part of
> WRITE_ONCE().

Ack, will fix.

Thanks

Farhan

>
>>   	}
>>   	spin_unlock(&zpci_iomap_lock);
>>   }
>>   
> Thanks for working on this.
>
> Warm regards,
> Niklas
