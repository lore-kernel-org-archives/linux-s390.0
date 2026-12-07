Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796650257;
	b=BtmKs1d990vaNcPmy5umamr4mLaQJUh9OEcgWzrHjWaUVua0Kab2+6Be8YhMNd+NW8SU
	 39PfMugLNEHF47vpx23poD56O4uecP5l5UEZorWqhApqjo0DjQmX5ACuGy8Ss2DOBoUPq
	 34VUDHueffPyP70FbjlXdgOiSwRYI/UUOejBb2dPJXuKXDnqZHOfl+5vfo2wa6TDxD5bZ
	 01LiMPatJi5ZibLUQsV6I2uXZYQlysWfunKr+62Onvxglv9Uq9nvBY05s15Yo6VwV6P1u
	 MTnVRE/C+whhBoP5hL/Mqrz64dpkE3srKc2GHxEmrbMEwgfoN6quLHssOvIRBpPNqwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796650257;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=BhZKsAZmTy6LerDiQI5mwSceI5lEqGWlL+KH35OdpQI=;
	b=5rG5mPAMvhLErVMj87xEOHVc7Aw58/I/f4zv2SOZEVuAjWEF81UWC8kjBWBe4kDEp2zu
	 eIArgOmNdrZDplkbYSpHUyzBvCBnzeQb+9aKxHw04LkKpUlrQE2K1pRRjNl7Hw8tf/2QE
	 0gPXryXMwS/Fb6de1QozfJP7ERxMDUHBkKHxCGJqQBHg2I157G29/Pfs9PyGYJV6X/SNo
	 dnsw5BCnHerAHpHuuOuUYcaHiFKrID3znvX9dkpU1h8L17rjIcJONjv6fbf0+YEp2TIM+
	 bF9LD82jykhdZiTeC3+eswfY6GxXVbayBqy6lH+H199wPptotMXJA0rUZmKY403iaHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Rb0E5APM;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BF0F606A31D;
	Mon,  7 Dec 2026 13:30:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BF0F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Rb0E5APM
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AURCS2049076;
	Mon, 7 Dec 2026 13:30:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=BhZKsA
	ZmTy6LerDiQI5mwSceI5lEqGWlL+KH35OdpQI=; b=Rb0E5APMAVPkWDjmJ0zItO
	jQh8dLygbQNuW3zV4I514hjZUyOWR0wuMTsRFdSLlr3LEO1jtoi3rxcWVNEu6NWp
	aOsQqL5NeXo0v6HEcCD5L7CwGC4diEbMxEidrtHTAY3+cEOHsQdvX6ZK0TKSQOmX
	gLcih9oL8CcjuIEEBFE/+/JZ9sKuccgTNWPZ3yIuuf7oU+rkYGPqp6L75r29LfW6
	glSC9jGf63XxVJo7leVePrpkdpUP3ASvAeUfkn/r8lnLgsXoKrk4YY+nQHjpxpA9
	6sCkLsbd30NSj6sA3NIBu0eCaO3U2tuczVN7Flz7AgYy8qbWBwcHzGZHxP1NXr4A
	==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca430xex-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 13:30:54 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AYOws3471759;
	Mon, 7 Dec 2026 13:30:53 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jcxeh55h3-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 13:30:53 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com [10.39.53.229])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7DUp7h31195866
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 13:30:52 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 8EAF958059;
	Mon,  7 Dec 2026 13:30:51 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id E526F5805C;
	Mon,  7 Dec 2026 13:30:49 +0000 (GMT)
Received: from p-imbrenda (unknown [9.68.31.243])
	by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 13:30:49 +0000 (GMT)
Date: Mon, 7 Dec 2026 14:30:47 +0100
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: Janosch Frank <frankja@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org, borntraeger@de.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: Re: [PATCH v2 1/5] KVM: s390: Only allocate page table when cmma is
 enabled
Message-ID: <20261207143047.74460ffc@p-imbrenda>
In-Reply-To: <22cf14c4-6cb4-430a-b712-1fc32b3f5ed2@linux.ibm.com>
References: <20261207115911.155224-1-imbrenda@linux.ibm.com>
	<20261207115911.155224-2-imbrenda@linux.ibm.com>
	<db12ba56-1e63-4d92-9cb5-d71d07c54bb2@linux.ibm.com>
	<20261207140210.19a8cac4@p-imbrenda>
	<22cf14c4-6cb4-430a-b712-1fc32b3f5ed2@linux.ibm.com>
Organization: IBM
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MyBTYWx0ZWRfX+C5DsvKzHVhM
 bP6wrPoaa46PzYnih+ldTD3kscSDqwvgQ4nfZb9HTSqtOgThCKMYmP07hN4BLRY7p9xhivqW5az
 +/ydEhgTug0SNfFsPERcGMdy49SA4W5Lh0IVNEmwu+qArxVIonmsGPO+1yUBW8n22NmbDWpNJ1e
 zTHjvd5JC0o1dU+ujuoaavXStXvadIW8C3SxJXBTleS6/X8cTV5LV9T1Zv28Y8eezE3t/s2+pXb
 AXB3vUaNB0NBhU2r1OrBMS8cdpfa00wR2svk00TEfddXu2sP86PDxNCwsCsdfLZZO7eIMRUUN+A
 K7k6ntiEpH4DdPbTLdyfxumMHNE1d2DGaGY3rrSxeqdwPtly/eOXgsOtV58VbFUQxmDs/SLv5bL
 Fj1CJO2bQsT/2eTSNgR6VcZ/aocH6hdLaUJQhY8J3jlJ0FpikqCJcSeDMdFjb0kC7mB4H38bWYs
 ol/8hlO8QndPQB2kbdA==
X-Proofpoint-GUID: E-HB9R_Q9XzmWC2YIhKKGp0EVoyYRzF9
X-Proofpoint-ORIG-GUID: E-HB9R_Q9XzmWC2YIhKKGp0EVoyYRzF9
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b16b50e cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=DqAba0oi4ZTCPSVSeI8A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MyBTYWx0ZWRfX/2DIsneHxhE0
 lEZl+xOQbG5KnX0vUqrG5FXwyDl0AKDTHVvKlEyEu/IDuZzPSlo7UQMg9CXRHEGk7sUldDkjJPs
 MCi7tdzDbSWn9qGG8gqXhkb4+DxFx0I=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070043

On Mon, 7 Dec 2026 14:16:12 +0100
Janosch Frank <frankja@linux.ibm.com> wrote:

> On 12/7/26 2:02 PM, Claudio Imbrenda wrote:
> > On Mon, 7 Dec 2026 13:55:17 +0100
> > Janosch Frank <frankja@linux.ibm.com> wrote:
> >   
> >> On 12/7/26 12:59 PM, Claudio Imbrenda wrote:  
> >>> When a guest-originated page fault happens, if CMMA is enabled, and if
> >>> the fault looks like it is the first fault in the segment, allocate
> >>> only the page table, and do not attempt to also actually fault-in the
> >>> memory. Whether the fault is the first one is determined by checking
> >>> that the gmap tables have neither page tables nor large pages for the
> >>> faulting address.
> >>>
> >>> For a CMMA-enabled guest, the first fault in a segment is almost surely
> >>> caused by the guest running ESSA. Once the page table is in place, even
> >>> if all the entries within are not present, ESSA will not cause any
> >>> further page faults.
> >>>
> >>> If the origin of the fault was not ESSA, a new DAT fault will occur
> >>> immediately, which will then go through the normal path (since the ptes
> >>> are now reachable) and actually fault-in the memory.
> >>>
> >>> Without this fix, ESSA will cause a fault on the first page of each
> >>> segment (1M block). If userspace is backing the guest with huge pages
> >>> (hugetlbfs or THP), the page fault will be resolved by faulting in the
> >>> whole huge page. The result is that, at guest startup, the whole guest
> >>> memory is faulted in, since the guest will usually mark all of its
> >>> memory at boot using ESSA.
> >>>
> >>> With this fix, no extra guest memory is allocated. This will also
> >>> prevent the first page in each segment from being faulted in, regardless
> >>> of hugepages.
> >>>
> >>> Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
> >>> Cc: stable@vger.kernel.org
> >>> Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
> >>> ---
> >>>    arch/s390/kvm/gmap/dat.h     |  1 +
> >>>    arch/s390/kvm/gmap/faultin.c | 24 ++++++++++++++++++++++--
> >>>    arch/s390/kvm/s390/s390.c    |  1 +
> >>>    3 files changed, 24 insertions(+), 2 deletions(-)
> >>>
> >>> diff --git a/arch/s390/kvm/gmap/dat.h b/arch/s390/kvm/gmap/dat.h
> >>> index 79efc56710b7..d273956b3eb7 100644
> >>> --- a/arch/s390/kvm/gmap/dat.h
> >>> +++ b/arch/s390/kvm/gmap/dat.h
> >>> @@ -522,6 +522,7 @@ struct guest_fault {
> >>>    	bool attempt_pfault;	/* Attempt a pfault first */
> >>>    	bool valid;		/* This entry contains valid data */
> >>>    	bool crste_region3;     /* Whether crstep refers to a region3 entry */
> >>> +	bool guest_originated;	/* Fault event actually generated by guest operation */  
> >>
> >> Can we go with mem_access, is_access or something similar?
> >>
> >> bool is_access; /* Caused by r/w access, not management actions like
> >> ESSA. */
> >>
> >> For me, access would be a read/write and essa is a management fault
> >> (PFMF can be either depending on the selected function).  
> > 
> > but ESSA will trigger it. the point of that flag is to check whether
> > the fault comes from the guest (actual fault while running the
> > guest), or from the host (i.e. ioctl or other faults generated while
> > interpreting instructions)  
> 
> In my mind I read this as an essa flag...
> 
> The drawback is then that we'll get one more fault per 1MB if it was not 
> ESSA. That should be reasonable.

true, but if the guest nedds cmma enabled *and* needs to have used
ESSA at least once; it's a reasonable assumption that all first faults
will be due to ESSA.

the only alternative is to make cmma and THP/hugetlbfs completely
mutually exclusive, which is also not completely trivial.
 
> Why do you fence that between guest/host originated?

because we return success without actually faulting-in a page. This
would break lots of code that assumes that if a fault is successful,
then the page will be there.

if it's guest-originated, we don't care: if it was something else than
ESSA, we will fault again immediately and everything will work.
