Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648125;
	b=JpRMcmLqMEi7+YrMKd0EOokKGk2bycJLfDHVQvyCVmqdYvOZkSUxsgX1Y+AlEsxz8zB+
	 iWHw63M6agYUM/AcYfAu9l1Xmakss5+fANCtBVAb+ELTCPDnCKWYNkIho7ozbkazoQBX7
	 ltkxtUFT47b5FSQIduyOyn1UGtNLtASxbOn4IUXPyNcme8zt8q7u6x8rtQXEfe/1qbgbi
	 IZ9Df9BNo+Ar6O68M6V7j5gFUlhLUBpYulsjSdYQ8JUqxe+xo1v+lpKxHxr0uo+mWN9q4
	 dwg9JZmRwmRlaa4U6sU/kxY9RBOm8zaWZBINzqOa+D2nqGps8LAR8iVVpMMzXvTmqMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648125;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=MYoa0JdIjNsMCJBZMUdLGKkxckSq2obpJU2DXVcMaCE=;
	b=ljAm/LrUGj3hrV0DB+6NC4vpvlyTU57rC53tW26HtyjKrou0iipzamkChNrKb0s1MdwP
	 D9hpwzJ75p+on1+ya4KeFYogI0yVhMmnzg4WO9dH7R49RHswXeAxVpAqsH6icZ+gQkQJX
	 Cxsd7+qwmF+n8umFe3CNqBH3nESIYCk6CSpopat8JFI9fRbid8BybmLs5NavaaMRYgc01
	 tPH6z6l9RDjtsAk4ejpw+nODkO6ntYiTWORcLvS4XLWpjT+v0NaiO2pkC/kzsCj8t03bc
	 UmKRBrVjtG1NBcmjeddgW9TBRERz8RoXsO7tbF/zzk784nDB08wqjYVBzCwNOY0mqNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GNjnwKAU;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2456606A32F;
	Mon,  7 Dec 2026 12:55:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2456606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=GNjnwKAU
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AUTkF1912879;
	Mon, 7 Dec 2026 12:55:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=MYoa0J
	dIjNsMCJBZMUdLGKkxckSq2obpJU2DXVcMaCE=; b=GNjnwKAUOUKgQF0gzWO1qG
	yKxgswZnO0R9IcgphoKFFm7VoGXmNCEvDNz4ePPZI9A+TsX1iI1Lm9EjmhAD/zFs
	f9XypMzuLB/uFwGl3caasysikeuPse+eSvgG2vSlsiYVFYoHBEfxDtcFhMIlGZbv
	OI+cMEo33CY7hbPRZNjZOTajVdUmB0YiY70wnj2G+AHK1gOFxCxBbMxuFxsNNGnd
	kEp3URlc71J0ocWYbNyCpTBz/+Pt5FlVFfB9YezD1QhW2vx9NfFt+h28vdDEwqqf
	HGQbrYjeIxuHkHhvg4uxYzb/WresFmMicVXO1RUgI9jBgUm5883iXBmPVLVpbkVg
	==
Received: from ppma21.wdc07v.mail.ibm.com (5b.69.3da9.ip4.static.sl-reverse.com [169.61.105.91])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca8s0k2d-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 12:55:21 +0000 (GMT)
Received: from pps.filterd (ppma21.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma21.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYIbC3798841;
	Mon, 7 Dec 2026 12:55:20 GMT
Received: from smtprelay04.wdc07v.mail.ibm.com ([172.16.1.71])
	by ppma21.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcwxk548h-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 12:55:20 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay04.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7CtJVS37356174
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 12:55:19 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id F3C0458056;
	Mon,  7 Dec 2026 12:55:18 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id B2D0E5803F;
	Mon,  7 Dec 2026 12:55:17 +0000 (GMT)
Received: from [9.111.32.229] (unknown [9.111.32.229])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 12:55:17 +0000 (GMT)
Message-ID: <db12ba56-1e63-4d92-9cb5-d71d07c54bb2@linux.ibm.com>
Date: Mon, 7 Dec 2026 13:55:17 +0100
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
Subject: Re: [PATCH v2 1/5] KVM: s390: Only allocate page table when cmma is
 enabled
To: Claudio Imbrenda <imbrenda@linux.ibm.com>, kvm@vger.kernel.org
Cc: linux-s390@vger.kernel.org, borntraeger@de.ibm.com, david@kernel.org,
        nrb@linux.ibm.com, gra@linux.ibm.com, seiden@linux.ibm.com
References: <20261207115911.155224-1-imbrenda@linux.ibm.com>
 <20261207115911.155224-2-imbrenda@linux.ibm.com>
Content-Language: en-US
From: Janosch Frank <frankja@linux.ibm.com>
Autocrypt: addr=frankja@linux.ibm.com; keydata=
 xsFNBFubpD4BEADX0uhkRhkj2AVn7kI4IuPY3A8xKat0ihuPDXbynUC77mNox7yvK3X5QBO6
 qLqYr+qrG3buymJJRD9xkp4mqgasHdB5WR9MhXWKH08EvtvAMkEJLnqxgbqf8td3pCQ2cEpv
 15mH49iKSmlTcJ+PvJpGZcq/jE42u9/0YFHhozm8GfQdb9SOI/wBSsOqcXcLTUeAvbdqSBZe
 zuMRBivJQQI1esD9HuADmxdE7c4AeMlap9MvxvUtWk4ZJ/1Z3swMVCGzZb2Xg/9jZpLsyQzb
 lDbbTlEeyBACeED7DYLZI3d0SFKeJZ1SUyMmSOcr9zeSh4S4h4w8xgDDGmeDVygBQZa1HaoL
 Esb8Y4avOYIgYDhgkCh0nol7XQ5i/yKLtnNThubAcxNyryw1xSstnKlxPRoxtqTsxMAiSekk
 0m3WJwvwd1s878HrQNK0orWd8BzzlSswzjNfQYLF466JOjHPWFOok9pzRs+ucrs6MUwDJj0S
 cITWU9Rxb04XyigY4XmZ8dywaxwi2ZVTEg+MD+sPmRrTw+5F+sU83cUstuymF3w1GmyofgsU
 Z+/ldjToHnq21MNa1wx0lCEipCCyE/8K9B9bg9pUwy5lfx7yORP3JuAUfCYb8DVSHWBPHKNj
 HTOLb2g2UT65AjZEQE95U2AY9iYm5usMqaWD39pAHfhC09/7NQARAQABzSVKYW5vc2NoIEZy
 YW5rIDxmcmFua2phQGxpbnV4LmlibS5jb20+wsF3BBMBCAAhBQJbm6Q+AhsjBQsJCAcCBhUI
 CQoLAgQWAgMBAh4BAheAAAoJEONU5rjiOLn4p9gQALjkdj5euJVI2nNT3/IAxAhQSmRhPEt0
 AmnCYnuTcHRWPujNr5kqgtyER9+EMQ0ZkX44JU2q7OWxTdSNSAN/5Z7qmOR9JySvDOf4d3mS
 bMB5zxL9d8SbnSs1uW96H9ZBTlTQnmLfsiM9TetAjSrR8nUmjGhe2YUhJLR1v1LguME+YseT
 eXnLzIzqqpu311/eYiiIGcmaOjPCE+vFjcXL5oLnGUE73qSYiujwhfPCCUK0850o1fUAYq5p
 CNBCoKT4OddZR+0itKc/cT6NwEDwdokeg0+rAhxb4Rv5oFO70lziBplEjOxu3dqgIKbHbjza
 EXTb+mr7VI9O4tTdqrwJo2q9zLqqOfDBi7NDvZFLzaCewhbdEpDYVu6/WxprAY94hY3F4trT
 rQMHJKQENtF6ZTQc9fcT5I3gAmP+OEvDE5hcTALpWm6Z6SzxO7gEYCnF+qGXqp8sJVrweMub
 UscyLqHoqdZC2UG4LQ1OJ97nzDpIRe0g6oJ9ZIYHKmfw5jjwH6rASTld5MFWajWdNsqK15k/
 RZnHAGICKVIBOBsq26m4EsBlfCdt3b/6emuBjUXR1pyjHMz2awWzCq6/6OWs5eANZ0sdosNq
 dq2v0ULYTazJz2rlCXV89qRa7ukkNwdBSZNEwsD4eEMicj1LSrqWDZMAALw50L4jxaMD7lPL
 jJbazsFNBFubpD4BEADAcUTRqXF/aY53OSH7IwIK9lFKxIm0IoFkOEh7LMfp7FGzaP7ANrZd
 cIzhZi38xyOkcaFY+npGEWvko7rlIAn0JpBO4x3hfhmhBD/WSY8LQIFQNNjEm3vzrMo7b9Jb
 JAqQxfbURY3Dql3GUzeWTG9uaJ00u+EEPlY8zcVShDltIl5PLih20e8xgTnNzx5c110lQSu0
 iZv2lAE6DM+2bJQTsMSYiwKlwTuv9LI9Chnoo6+tsN55NqyMxYqJgElk3VzlTXSr3+rtSCwf
 tq2cinETbzxc1XuhIX6pu/aCGnNfuEkM34b7G1D6CPzDMqokNFbyoO6DQ1+fW6c5gctXg/lZ
 602iEl4C4rgcr3+EpfoPUWzKeM8JXv5Kpq4YDxhvbitr8Dm8gr38+UKFZKlWLlwhQ56r/zAU
 v6LIsm11GmFs2/cmgD1bqBTNHHcTWwWtRTLgmnqJbVisMJuYJt4KNPqphTWsPY8SEtbufIlY
 HXOJ2lqUzOReTrie2u0qcSvGAbSfec9apTFl2Xko/ddqPcZMpKhBiXmY8tJzSPk3+G4tqur4
 6TYAm5ouitJsgAR61Cu7s+PNuq/pTLDhK+6/Njmc94NGBcRA4qTuysEGE79vYWP2oIAU4Fv6
 gqaWHZ4MEI2XTqH8wiwzPdCQPYsSE0fXWiYu7ObeErT6iLSTZGx4rQARAQABwsFfBBgBCAAJ
 BQJbm6Q+AhsMAAoJEONU5rjiOLn4DDEP/RuyckW65SZcPG4cMfNgWxZF8rVjeVl/9PBfy01K
 8R0hajU40bWtXSMiby7j0/dMjz99jN6L+AJHJvrLz4qYRzn2Ys843W+RfXj62Zde4YNBE5SL
 jJweRCbMWKaJLj6499fctxTyeb9+AMLQS4yRSwHuAZLmAb5AyCW1gBcTWZb8ON5BmWnRqeGm
 IgC1EvCnHy++aBnHTn0m+zV89BhTLTUal35tcjUFwluBY39R2ux/HNlBO1GY3Z+WYXhBvq7q
 katThLjaQSmnOrMhzqYmdShP1leFTVbzXUUIYv/GbynO/YrL2gaQpaP1bEUEi8lUAfXJbEWG
 dnHFkciryi092E8/9j89DJg4mmZqOau7TtUxjRMlBcIliXkzSLUk+QvD4LK1kWievJse4mte
 FBdkWHfP4BH/+8DxapRcG1UAheSnSRQ5LiO50annOB7oXF+vgKIaie2TBfZxQNGAs3RQ+bga
 DchCqFm5adiSP5+OT4NjkKUeGpBe/aRyQSle/RropTgCi85pje/juYEn2P9UAgkfBJrOHvQ9
 Z+2Sva8FRd61NJLkCJ4LFumRn9wQlX2icFbi8UDV3do0hXJRRYTWCxrHscMhkrFWLhYiPF4i
 phX7UNdOWBQ90qpHyAxHmDazdo27gEjfvsgYMdveKknEOTEb5phwxWgg7BcIDoJf9UMC
In-Reply-To: <20261207115911.155224-2-imbrenda@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=KqjYSmWN c=1 sm=1 tr=0 ts=6b16acb9 cx=c_pps
 a=GFwsV6G8L6GxiO2Y/PsHdQ==:117 a=GFwsV6G8L6GxiO2Y/PsHdQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=VnNF1IyMAAAA:8 a=jpzN5KuHgut1ZqaubbMA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: v7BTR5Mif9dUyD1cPj7wu0uuXnffwrKM
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfX1TWMGnDBYmtc
 2gdCc/MxsBBvEvo8mya9+mEeN1MP4wzlKc07WPejP3OzpxjV0EhT1/6mHP5Dj4aLVFVfNu9V/NH
 y83wVIp86PZuKcIv29/tXrxRuOLMVYe1ZW+w6VN4siDlLu64wkuF+OSGJ7x95fHYVT2TCU7EP1c
 4erZFsT9jPll2y+L7N4vhOiZhmVv9tdk81ReBmnxqtbyACq6rOzpOoxBcJPH17ooZKiZsteEgTW
 uNokh+xufX5T+7y/TLiZ68spYa1Bq2wRYMD0cfUH8n/rMKzULEamgY73Y7Vdn8hUPUCqH0F575X
 hiOMIce5U+4tAjToCSFyo5eVfxShTQrc0yj4j1wMPELMokptSAm4ggImptM7YsrmWXbERMUu34C
 paHLJcXV0pqK040gmGQ6Brxs6Kx9EtS2iwypDItKuad3kJjR0Xj2wt4pmRW43kLQl/xmUZsUKvV
 5pk4QDy/ALg7bhc3+hQ==
X-Proofpoint-ORIG-GUID: v7BTR5Mif9dUyD1cPj7wu0uuXnffwrKM
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAzOSBTYWx0ZWRfX9Dzpa3FEsMLz
 kDKfBsERJ9pQLvzhisuXHXVM673rE7Oonpo1NwFdf8oJM6V7mKSN9YVCCF9OHL+3+Ah4K6TbpUz
 qA0zgzo2KgUYCym3h0j5P+5bQYbivAE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 suspectscore=0 clxscore=1015 spamscore=0 malwarescore=0
 bulkscore=0 lowpriorityscore=0 phishscore=0 priorityscore=1501
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612070039

On 12/7/26 12:59 PM, Claudio Imbrenda wrote:
> When a guest-originated page fault happens, if CMMA is enabled, and if
> the fault looks like it is the first fault in the segment, allocate
> only the page table, and do not attempt to also actually fault-in the
> memory. Whether the fault is the first one is determined by checking
> that the gmap tables have neither page tables nor large pages for the
> faulting address.
> 
> For a CMMA-enabled guest, the first fault in a segment is almost surely
> caused by the guest running ESSA. Once the page table is in place, even
> if all the entries within are not present, ESSA will not cause any
> further page faults.
> 
> If the origin of the fault was not ESSA, a new DAT fault will occur
> immediately, which will then go through the normal path (since the ptes
> are now reachable) and actually fault-in the memory.
> 
> Without this fix, ESSA will cause a fault on the first page of each
> segment (1M block). If userspace is backing the guest with huge pages
> (hugetlbfs or THP), the page fault will be resolved by faulting in the
> whole huge page. The result is that, at guest startup, the whole guest
> memory is faulted in, since the guest will usually mark all of its
> memory at boot using ESSA.
> 
> With this fix, no extra guest memory is allocated. This will also
> prevent the first page in each segment from being faulted in, regardless
> of hugepages.
> 
> Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
> Cc: stable@vger.kernel.org
> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
> ---
>   arch/s390/kvm/gmap/dat.h     |  1 +
>   arch/s390/kvm/gmap/faultin.c | 24 ++++++++++++++++++++++--
>   arch/s390/kvm/s390/s390.c    |  1 +
>   3 files changed, 24 insertions(+), 2 deletions(-)
> 
> diff --git a/arch/s390/kvm/gmap/dat.h b/arch/s390/kvm/gmap/dat.h
> index 79efc56710b7..d273956b3eb7 100644
> --- a/arch/s390/kvm/gmap/dat.h
> +++ b/arch/s390/kvm/gmap/dat.h
> @@ -522,6 +522,7 @@ struct guest_fault {
>   	bool attempt_pfault;	/* Attempt a pfault first */
>   	bool valid;		/* This entry contains valid data */
>   	bool crste_region3;     /* Whether crstep refers to a region3 entry */
> +	bool guest_originated;	/* Fault event actually generated by guest operation */

Can we go with mem_access, is_access or something similar?

bool is_access; /* Caused by r/w access, not management actions like 
ESSA. */

For me, access would be a read/write and essa is a management fault 
(PFMF can be either depending on the selected function).



