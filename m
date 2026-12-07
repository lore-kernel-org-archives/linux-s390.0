Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648546;
	b=AkmfWkQiK16cmY+8whGnuFEc7Bhbaa+WwIKELeuvzhyX0+5ALX6OwsQhcG+FdxIoyalV
	 B/0bjfjR7cufMApC+o4qaQrmiA/EDtZ347VXNLpWK5a50VE8YTPpOZkMu16XLO5/RUVeI
	 QQ/kpNh5GVeVztW/6BfQjF6pQdaI3xFT8kavIvfilTSJX1IAuMb6IpAuqUEFgvLJFft6x
	 77XPixYleFXtZPv1+WToQ3k0UNAY58856xpd1d8IZwSGHZ6fksXVukNWdL04ndwqhJjkz
	 9nyAFwDERZsVqGixjJUGRVdzogfIXStG2EsC2F7CVNYEU3xF6P0GelbS4ASbZcuv9Ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648546;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:In-Reply-To:References:Organization:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=0RBi0NiyF9z8qGTNCLNN3gdZqoE/B07KQ8zQwVuqHLA=;
	b=T6Yl6myPB0n4aH1VIAe41TUDqLNJ7qwXI38wueTQEN3pxmlWY09zp3tdAGlsnnO0rBal
	 tOFRfeoVz8uzXMF74ksSkr0nzMrzIqlAwQevL2y4loj02BnesKIJRs6TIKfbYDCFWLXth
	 zAVMepTMR6cVOKUNMmJi3oJuoxAnlPvnUZA9Qtx6RQ2IMNXRlssoxeXsSdLkjyyc10MFD
	 2KtJdpR+Ja0X9yxdD3W2qZV1wZAwQpb8Nm4wjanzFC7j21Of7Ks/aRzd2h0IxAIAqE0o+
	 vde2swzQddaH/VTFq45jJUc8BFhX+1BfNEiJ2Zu0hQPfa3kd8SjT/aMzEPKsv0gWa4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=j4D8r4Y4;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF74E606A31D;
	Mon,  7 Dec 2026 13:02:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF74E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=j4D8r4Y4
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AV94J1900023;
	Mon, 7 Dec 2026 13:02:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=0RBi0N
	iyF9z8qGTNCLNN3gdZqoE/B07KQ8zQwVuqHLA=; b=j4D8r4Y4bm65AGgN5JXtfN
	0kfKjvoQbzFEDcVKQU7LIvvrFvJ3FMVTIKvTX3tSdoWdTSE65Q2Tt9Bn8A45WuJM
	r72RuTJ/YJ7qtYZAfgNEWO3lDE8RtoKMuM/6Lj4qyP790vHmTVEbz/vSxoOLoscb
	l0vWcnkaOhG4yCPvl29uSPNLluXq+tP2T3Yy+yI7DCHvBF7inlc1OyTZkS1E4a0a
	fdRp8fLccjwKq8CYU8TeQ1tOioNixZ9zdTuhNXhstaHc0Dr0/RhcBrsZF8bIbpQ+
	lDK5EEC38rq3eBJbbBtNNn2+DX3M8byExeJjwtUWzoazP+xJyDMq0vQQyD+nEurA
	==
Received: from ppma13.dal12v.mail.ibm.com (dd.9e.1632.ip4.static.sl-reverse.com [50.22.158.221])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jc92c8spj-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 13:02:18 +0000 (GMT)
Received: from pps.filterd (ppma13.dal12v.mail.ibm.com [127.0.0.1])
	by ppma13.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AZ3b91243714;
	Mon, 7 Dec 2026 13:02:17 GMT
Received: from smtprelay03.wdc07v.mail.ibm.com ([172.16.1.70])
	by ppma13.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jcy5gvynm-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 07 Dec 2026 13:02:17 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (smtpav01.dal12v.mail.ibm.com [10.241.53.100])
	by smtprelay03.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B7D1Nwd26018520
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 7 Dec 2026 13:01:23 GMT
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id D5DE758058;
	Mon,  7 Dec 2026 13:02:15 +0000 (GMT)
Received: from smtpav01.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 673945805D;
	Mon,  7 Dec 2026 13:02:14 +0000 (GMT)
Received: from p-imbrenda (unknown [9.68.31.243])
	by smtpav01.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Mon,  7 Dec 2026 13:02:14 +0000 (GMT)
Date: Mon, 7 Dec 2026 14:02:10 +0100
From: Claudio Imbrenda <imbrenda@linux.ibm.com>
To: Janosch Frank <frankja@linux.ibm.com>
Cc: kvm@vger.kernel.org, linux-s390@vger.kernel.org, borntraeger@de.ibm.com,
        david@kernel.org, nrb@linux.ibm.com, gra@linux.ibm.com,
        seiden@linux.ibm.com
Subject: Re: [PATCH v2 1/5] KVM: s390: Only allocate page table when cmma is
 enabled
Message-ID: <20261207140210.19a8cac4@p-imbrenda>
In-Reply-To: <db12ba56-1e63-4d92-9cb5-d71d07c54bb2@linux.ibm.com>
References: <20261207115911.155224-1-imbrenda@linux.ibm.com>
	<20261207115911.155224-2-imbrenda@linux.ibm.com>
	<db12ba56-1e63-4d92-9cb5-d71d07c54bb2@linux.ibm.com>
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
X-Authority-Analysis: v=2.4 cv=eYao7LEH c=1 sm=1 tr=0 ts=6b16ae5a cx=c_pps
 a=AfN7/Ok6k8XGzOShvHwTGQ==:117 a=AfN7/Ok6k8XGzOShvHwTGQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=VnNF1IyMAAAA:8
 a=VwQbUJbxAAAA:8 a=o-S8yF4NEEPPCwu3V0AA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-ORIG-GUID: wZiFiyugpcDLhiR1u94E-SwUDclm4Zic
X-Proofpoint-GUID: wZiFiyugpcDLhiR1u94E-SwUDclm4Zic
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX+fWPvVUjGcuD
 53HcebtJ/8Xf9GXaHxyHrQwTlQuJ6VqJRJ8CBGct+tTgM1CufmdjJo9eYrMCU+lALSWuOUp2GFg
 lPLXZawsqpswBOqRVCqobM3s5W52FNs=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0MSBTYWx0ZWRfX64TVYG2hW/wv
 oCdHNeRlUmo+GL8fa7dwtho3Fn7F5sqRZeXQ+ABP/qXzGRhPp15jG6u5fQGKXd5QXGmLUA3O++S
 0Z3vBOLm0MiddUBkXcnP4KffkAz8L1xmxlDDZ65A98nK+KEHFXDGe7LwtJS3RJDLlt9qRU9TYQh
 lqRYLVwfC/auuciJrUjZQ0beehoCTI+Kutykfxp4OKY4MzQEZi0VEq0PaqOlWrpJypG6O+Z2y4P
 rMSVPS6bdcXKMDHKt7w8eXbFIY2CmqPIpVnJjMZQkSiIX2AJZN6MRUO5VYaakIPgcXKUH4YHk1v
 kiy2FmBkpxun8kpGnnf5xLfDJ8r9bkkFmvFT+ictCM2UTzJvEisCNYsYjM8yGpjzhoTht10MSjC
 Gfry4ZR8gDD53qv8YxDFWxAGoWPO5WMh5VuVujf+y/71pmPLSTICjdZVdeRYBTFrjGXPuxftdpo
 KJ2pMK23ZRDrR/d83NQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 lowpriorityscore=0 malwarescore=0 bulkscore=0 adultscore=0
 clxscore=1015 spamscore=0 phishscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070041

On Mon, 7 Dec 2026 13:55:17 +0100
Janosch Frank <frankja@linux.ibm.com> wrote:

> On 12/7/26 12:59 PM, Claudio Imbrenda wrote:
> > When a guest-originated page fault happens, if CMMA is enabled, and if
> > the fault looks like it is the first fault in the segment, allocate
> > only the page table, and do not attempt to also actually fault-in the
> > memory. Whether the fault is the first one is determined by checking
> > that the gmap tables have neither page tables nor large pages for the
> > faulting address.
> > 
> > For a CMMA-enabled guest, the first fault in a segment is almost surely
> > caused by the guest running ESSA. Once the page table is in place, even
> > if all the entries within are not present, ESSA will not cause any
> > further page faults.
> > 
> > If the origin of the fault was not ESSA, a new DAT fault will occur
> > immediately, which will then go through the normal path (since the ptes
> > are now reachable) and actually fault-in the memory.
> > 
> > Without this fix, ESSA will cause a fault on the first page of each
> > segment (1M block). If userspace is backing the guest with huge pages
> > (hugetlbfs or THP), the page fault will be resolved by faulting in the
> > whole huge page. The result is that, at guest startup, the whole guest
> > memory is faulted in, since the guest will usually mark all of its
> > memory at boot using ESSA.
> > 
> > With this fix, no extra guest memory is allocated. This will also
> > prevent the first page in each segment from being faulted in, regardless
> > of hugepages.
> > 
> > Fixes: e38c884df921 ("KVM: s390: Switch to new gmap")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Claudio Imbrenda <imbrenda@linux.ibm.com>
> > ---
> >   arch/s390/kvm/gmap/dat.h     |  1 +
> >   arch/s390/kvm/gmap/faultin.c | 24 ++++++++++++++++++++++--
> >   arch/s390/kvm/s390/s390.c    |  1 +
> >   3 files changed, 24 insertions(+), 2 deletions(-)
> > 
> > diff --git a/arch/s390/kvm/gmap/dat.h b/arch/s390/kvm/gmap/dat.h
> > index 79efc56710b7..d273956b3eb7 100644
> > --- a/arch/s390/kvm/gmap/dat.h
> > +++ b/arch/s390/kvm/gmap/dat.h
> > @@ -522,6 +522,7 @@ struct guest_fault {
> >   	bool attempt_pfault;	/* Attempt a pfault first */
> >   	bool valid;		/* This entry contains valid data */
> >   	bool crste_region3;     /* Whether crstep refers to a region3 entry */
> > +	bool guest_originated;	/* Fault event actually generated by guest operation */  
> 
> Can we go with mem_access, is_access or something similar?
> 
> bool is_access; /* Caused by r/w access, not management actions like 
> ESSA. */
> 
> For me, access would be a read/write and essa is a management fault 
> (PFMF can be either depending on the selected function).

but ESSA will trigger it. the point of that flag is to check whether
the fault comes from the guest (actual fault while running the
guest), or from the host (i.e. ioctl or other faults generated while
interpreting instructions)
