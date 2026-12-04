Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396083;
	b=n5mSQV2FI+YfJ5Lnc0USK2PJmEbZdqY2NE0h5Q/CUoaWRmacrOCaqVkJtw5aLd0tJr7U
	 ZOhOElDa3hl5FMb8mWKhG0QyGMeltOgRNJsEHpp8lr6WCojhr86NH9tUrV0k8kahIj2wI
	 lXgiojegvjYJIGYi10Y8eJSno+42im35QhYe7YCrpmAYgQYwj98qUkxFJGH8xy1OHkJsB
	 D+R8mofKWc7wINpmKQ7TlQIbcaCmc21UZ9V7iMhGtC0TGvh9wEH8HfL4S1cfCye3Lolgy
	 A8S7WfwL+Ixtgwdwbh6IONGdfYWUovzllRS1ibtITCU83eNkptiG17EbGUxrD0jBKDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396083;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Wp3nhi1/yrciMFxcGNg1N7RXXb+cyFkQsFooC45+PKE=;
	b=VziSXbVtwNGQ/oyC8D6qFiMPZ6SBDGNLt4KohWDgE1At49UUSZxxP1TSwzGce6TMbqh2
	 VMqPHQMqz++1F/psfVd7mv4H+6o9ZSZ23rRSgaHHX9Ua9NTKf0s2YbU2ZDDbjkTf6rcY+
	 IU8Gz8pXGYl8CJ/cQ4YXhcZ3xv/wc6jM7Imy7ER+iR3uaw7HxJapGCkeR4EhcshFY9YQA
	 8Cp/r/MnuC6riIgvoiJEAxjpJrsQPpq2XoHAH7pYf7CBdeu4bAgpwP1uKbs91lL5vineZ
	 KA5eA0dSpROVj/UIHa+YMEC42HokqXpyYy0/dWFL5Wgu3blAIw39LCldB61I3ZgzAlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UO6Hlliu;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A154606A32C;
	Fri,  4 Dec 2026 14:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4A154606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=UO6Hlliu
Received: from pps.filterd (m0353725.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYk8L1102875;
	Fri, 4 Dec 2026 14:54:38 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=Wp3nhi
	1/yrciMFxcGNg1N7RXXb+cyFkQsFooC45+PKE=; b=UO6Hlliu21ibMSOjAYbQnF
	Dsey+NUcyR2irG1CTb/E8PEQCtLDaCz+CI26jGRAw2gFhuHIt6SLoF4Bh6UAJky4
	tw6Y2iWfK/7OLlI/o0LdnlCLthe7vLZED80C1p170Ql2mrh7Wg6sQh/limZR4Upl
	XibNEZhAXzqFb8qWMrSP0WEuarTY/OUbYmmkmqSDCGQwfrOf/vLAv3UUmlyW06f/
	R5VcjEXiu9v2KeGBzMwXzjpXGKFuXt3B9Vrfj+Lfzi57qjWny5m6o1xEfN4W7j9c
	NvO/yPbzh3IOw62i7owRcughimzLvaXjcb4UJtaOptAwHoRiOyEWH6RyB135koTQ
	==
Received: from ppma12.dal12v.mail.ibm.com (dc.9e.1632.ip4.static.sl-reverse.com [50.22.158.220])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqght8jw-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:54:38 +0000 (GMT)
Received: from pps.filterd (ppma12.dal12v.mail.ibm.com [127.0.0.1])
	by ppma12.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYQqc2168987;
	Fri, 4 Dec 2026 14:54:37 GMT
Received: from smtprelay02.dal12v.mail.ibm.com ([172.16.1.4])
	by ppma12.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb5a1p0y5-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 14:54:37 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay02.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4Esan127329034
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 14:54:37 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D9CF55803F;
	Fri,  4 Dec 2026 14:54:36 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A51C858061;
	Fri,  4 Dec 2026 14:54:35 +0000 (GMT)
Received: from [9.61.248.30] (unknown [9.61.248.30])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 14:54:35 +0000 (GMT)
Message-ID: <b4b317e3-6e77-4729-8c11-2882e9898afd@linux.ibm.com>
Date: Fri, 4 Dec 2026 09:54:34 -0500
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
Subject: Re: [PATCH v13 0/5] vfio-pci/zdev: Improved zPCI Function Measurement
 Support
To: Alexander Gordeev <agordeev@linux.ibm.com>,
        Alex Williamson <alex@shazbot.org>
Cc: linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org,
        kvm@vger.kernel.org, hca@linux.ibm.com, gor@linux.ibm.com,
        borntraeger@linux.ibm.com, svens@linux.ibm.com, schnelle@linux.ibm.com,
        mjrosato@linux.ibm.com, alifm@linux.ibm.com, farman@linux.ibm.com,
        gbayer@linux.ibm.com, pasic@linux.ibm.com, frankja@linux.ibm.com,
        imbrenda@linux.ibm.com
References: <20261111162758.9792-1-oelghoul@linux.ibm.com>
 <05ba9f68-58b7-4629-9a9b-cb87fcd7eb99-agordeev@linux.ibm.com>
Content-Language: en-US
From: Omar Elghoul <oelghoul@linux.ibm.com>
In-Reply-To: <05ba9f68-58b7-4629-9a9b-cb87fcd7eb99-agordeev@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=eYyo7LEH c=1 sm=1 tr=0 ts=6b12d42e cx=c_pps
 a=bLidbwmWQ0KltjZqbj+ezA==:117 a=bLidbwmWQ0KltjZqbj+ezA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=V8glGbnc2Ofi9Qvn3v5h:22 a=VwQbUJbxAAAA:8
 a=cbKOdZmnChJNCRQJi7YA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX1nR5DkVpus1D
 FV+L/WKN1mLHMYsGd8fuMuLetnPehZ/DQaSwkavbpb6bZZlXuriTomFDbPVdPnqnlCu9O9WxuQy
 oHARhGEw/CjPRy7jDkfphLP8Jd0t50U=
X-Proofpoint-ORIG-GUID: zuWg8CR6YC3aQ4rrMYr6AOO0a_UaXga-
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA1OCBTYWx0ZWRfX7kZeReDqTkb6
 FEb8v9OpCM1LXTb16Lg94MC8HWP18z8bQRPwwHZPVJkwcon2DwP1OJu5YAxFpYbUcRmQdETHClU
 HNcJuaddRr+EdNykdGepJgMh5blppNLyYCVBlUaoxBxw7Z28BVw1HvpGUTQ7ZSnLSGoP2nmJ5Hy
 Dz/qNVly+HZoB0Kb0XNHwB19vNSTHg9czt2JTVOtXqCq9vXIv5FfdTK9uunKnGZHUeQ6Zv3LtNk
 NZil1hT5aJXztvnkMOmyLvYqhaZLLBaWFN4dDhLrqia2aL9NjxvKY0joqy7ik8+SXOix7inVqV9
 Iy7rn9l7yyKCuYPDIJCRqHfTRET6664pWQ54EVvipUqhDHbpGbLo5mQKOIUZOMlykNXdXDnIvao
 nZ/jXbMYvQxbdg5p9MndCo7lHl+tmibGFvWhPKSuy7J/+n5o/7vZZvoA2TjwhHHxfZclMecfWvE
 0rX/zEy3GnBQHfkEfOg==
X-Proofpoint-GUID: zuWg8CR6YC3aQ4rrMYr6AOO0a_UaXga-
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 bulkscore=0 spamscore=0 malwarescore=0 suspectscore=0
 adultscore=0 impostorscore=0 priorityscore=1501 phishscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040058

Polite ping, seems like this fell off the radar :) Thanks!

On 11/19/26 11:29 AM, Alexander Gordeev wrote:
> On Wed, Nov 11, 2026 at 11:27:53AM -0500, Omar Elghoul wrote:
>> This patch series improves support for function measurement for zPCI
>> passthrough devices on s390.
> ...
>> Motivation
>> ==========
>> The firmware on s390x machines allows for tracking a variety of statistics
>> relating to zPCI devices in a function measurement block (FMB). However,
>> the kernel currently lacks a structured mechanism of sharing this
>> information with userspace, beyond /sys/kernel/debug/pci/ID/statistics.
>> This can lead to shortcomings when running a guest on KVM with PCI
>> passthrough devices, as QEMU is unable to provide an accurate FMB snapshot
>> to the guest.
>>
>> Proposal
>> ========
>> We propose adding a new VFIO device feature to zPCI passthrough devices,
>> allowing userspace programs to read the latest FMB snapshot as it is
>> written by the firmware. We ensure that function measurement enablement is
>> preserved across device resets on the host. Furthermore, we guard against
>> host tampering with the FMB via sysfs when the zPCI device is in
>> passthrough to protect the VM's state.
>>
>> I'd appreciate some feedback on these patches.
>>
>> Thanks in advance.
>>
>> Omar Elghoul (5):
>>    s390/pci: Hold fmb_lock when enabling or disabling PCI devices
>>    s390/pci: Improve function measurement state management
>>    s390/pci: Improve FMB memory management
>>    s390/pci: Fence FMB enable/disable via debugfs for passthrough devices
>>    vfio-pci/zdev: Add VFIO FMB device features
>>
>>   arch/s390/include/asm/pci.h      |   8 +-
>>   arch/s390/pci/pci.c              | 123 +++++++++++++++++++++++--------
>>   arch/s390/pci/pci_debug.c        |  15 +++-
>>   drivers/vfio/pci/vfio_pci_core.c |   4 +
>>   drivers/vfio/pci/vfio_pci_priv.h |  18 +++++
>>   drivers/vfio/pci/vfio_pci_zdev.c |  64 ++++++++++++++++
>>   include/uapi/linux/vfio.h        |  30 ++++++++
>>   7 files changed, 226 insertions(+), 36 deletions(-)
> 
> Applied and put on a branch, as agreed:
> 
> git://git.kernel.org/pub/scm/linux/kernel/git/s390/linux.git zpci-meas-enh
> 
> Thanks!

