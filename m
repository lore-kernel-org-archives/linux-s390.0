Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129385;
	b=qc8rHpGWy9twKTVeOBUKW9gnGozfzZyqfhxpaUxFoKacHO8gzxAEHSDZQt1DLuvilLXg
	 lLQHXLyJ6QLCBU+d8E5TqnMnEc19S/S13sG8vQeINdrwQGB8/RKXz6CbFE1A0hhFd+xU1
	 TIuk2LfMVhFiOiZDRK8orHS8Uv9UFgq+h6zPgaBmB7/GN1nqP0uLNnTdJ3hc/fUjGcJIQ
	 eZMpwRrvOfXRbFn3BRrrdIN0y3n/6IyGpY1rHot/sHGP2TwNfx4UhhYTpK/0qZjOAGdem
	 VmfWrLT9f9aLbsvNDeN7S4Fe7Q+/caHylb6Je2qlUJAOTwdLNwUVZyNIVNn7Wd4bwSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129385;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/kq612sfaj4Ja0fUW3IHM9TMN4GFSg1gUVvLwRGvtjc=;
	b=SqxgK3tnNF7foUpnkcMbXY0FhgX4w23G2iA7P8T7tRNaorSrn1VqXeztUS5QpnIzj8bg
	 pVcHgXuhJ344tIO9jI5if9X8QXfo7AYmZ1E3fkOCnNJi30k5Ivd0XTAJNHX/vvfmy74Ei
	 kQ23OE98sQmnDGQHkfZBOWvvy3EkgLUjBwV4+BpEQyAj82tlEArDiIIcyPV5JoyYEkMLz
	 9q3mCOdIO0Ik/uUn6BQEwJjypZtCgw6jfx6WgWMiKSBB3aOF6oDLkETQUh0XXgoWZbOyP
	 zXvmnfYwQBfH5qfUhMXpdvZQSJivrQ18Ci4giDIte5TuqhgcZ+N2iN/RGwdAd5ZOycg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Tq4GprvS;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73FC2606A31A;
	Tue,  1 Dec 2026 12:49:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73FC2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Tq4GprvS
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AYlve1577475;
	Tue, 1 Dec 2026 12:49:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=/kq612sfaj4Ja0fUW3IHM9TMN4GFSg
	1gUVvLwRGvtjc=; b=Tq4GprvSxPch2N7c/9tARgj+Xh747SCRvWi8fQWxGWWEMS
	eAGDoqYe8IzzWMUfclFNtH2dt6dgLU9OBGfNjRB9kie9Sqjx4H7sO+ztnLwqd0tQ
	0yZbEul2TkxrOj2YVbz6pQHvc/i5eSY9lpSxlavcxc+1rKUbwwA9mFNlw5DjJu7W
	FgaTDZXACRfkPcNmflFYOtl3Iyt48Re231lpb3lENrkq8J/uP5upsTpOS11ubIxe
	/pujOaIvCtSXK0JYETU/5yTC/z2txgFn358uduW4YNa0PmEJhYVpzzEcSmtQYoYx
	mGujBCu3NkfWhSBswP8kBUDukXnVI2a9C9yxS3ug==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7pku42a5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 12:49:43 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1AYcC02530360;
	Tue, 1 Dec 2026 12:49:42 GMT
Received: from smtprelay02.fra02v.mail.ibm.com ([9.218.2.226])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4j8asgs39f-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Tue, 01 Dec 2026 12:49:42 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (smtpav04.fra02v.mail.ibm.com [10.20.54.103])
	by smtprelay02.fra02v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B1CnbtU51577340
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Tue, 1 Dec 2026 12:49:37 GMT
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 48A5720040;
	Tue,  1 Dec 2026 12:49:37 +0000 (GMT)
Received: from smtpav04.fra02v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id DFE5520043;
	Tue,  1 Dec 2026 12:49:36 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.87.159.116])
	by smtpav04.fra02v.mail.ibm.com (Postfix) with ESMTPS;
	Tue,  1 Dec 2026 12:49:36 +0000 (GMT)
Date: Tue, 1 Dec 2026 13:49:35 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: Claudio Imbrenda <imbrenda@linux.ibm.com>,
        Janosch Frank <frankja@linux.ibm.com>,
        Sven Schnelle <svens@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>,
        Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
        linux-s390@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/5] s390/mm: Remove unused nodat parameter from ptep
 flush helpers
Message-ID: <08fa3e54-d3f9-4b91-aec7-5673b063171d-agordeev@linux.ibm.com>
References: <20261124135948.1295745-1-hca@linux.ibm.com>
 <20261124135948.1295745-3-hca@linux.ibm.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261124135948.1295745-3-hca@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Authority-Analysis: v=2.4 cv=KZZHIgYD c=1 sm=1 tr=0 ts=6b0ec267 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VnNF1IyMAAAA:8
 a=RvfJmFtiaryHiUHdTYgA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfXzgcZrah29zis
 li95RLGQ9kAf90gjfHwFy6JJ9Hw9UVqTNK/yTEskId9pSvjzPbpI65Kh0gs1Zv8M1kLwfh34lij
 5sJQ8rV37yAIM029/Aw/LBeHYUswBpmlpVI1RWCZovIUYWejqy3Q8OnhhvmqYHGysjBavLc08eW
 yNBlplEvgG7pxhGOcjIGyRl7ggbDEb6hIyRmk+huOSN9j0t4gKIOzHYzq5fOc89USHO83KzPyfG
 BXJMJT7HjwWDBGx6KnE+GGsSXVr2FxzajDv9Y3Z6TCROOtK9Gl0JgPxzg0w/iK6poTDl+7SC9PW
 d1XBXibdVdDCq+mB1caVPbTWjW2x08xCA1qeNRjshcWoJDlFowWZq4PvaUMjiT1LmqxChLthrxT
 YtG/pkaQ96a+2F9R04mDzkfNFNZDpDUCpK6yOg2fwr/pjC0F3jLjvb31dSAUQ5gdkiUZfKXzpQU
 VtazUYuVAHv0n9IBDbw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA1MCBTYWx0ZWRfX5fxRucNhCyMw
 SXP3MpVB5uhuehJAPE7Ccq7I5Z8wjj5iKteCcTNXG3lmuzREdUHXwgN59jJiQqhPCDKN2x8YSSs
 AAXPE28IKAh9SXAoSb7ephUlmOdeyjI=
X-Proofpoint-ORIG-GUID: A2fzOPl0nN4x79UoWUf-t_DtfZK8KWOU
X-Proofpoint-GUID: A2fzOPl0nN4x79UoWUf-t_DtfZK8KWOU
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_02,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 malwarescore=0 adultscore=0 spamscore=0
 suspectscore=0 lowpriorityscore=0 priorityscore=1501 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612010050

On Tue, Nov 24, 2026 at 02:59:45PM +0100, Heiko Carstens wrote:
> The nodat parameter of ptep_ipte_local() and ptep_ipte_global() is not
> used anymore. Remove it and update its callers.
> 
> Signed-off-by: Heiko Carstens <hca@linux.ibm.com>
> ---
>  arch/s390/mm/pgtable.c | 26 ++++++++++----------------
>  1 file changed, 10 insertions(+), 16 deletions(-)

Reviewed-by: Alexander Gordeev <agordeev@linux.ibm.com>
