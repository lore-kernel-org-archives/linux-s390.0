Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796998180;
	b=0usS8UzSK6mLNvOPFVPFYM7Ry8xf5f9k+nUUmUUxrzNfLzizuHE9NpDGF7o5nmSxdPLI
	 I69bEhHK8PlYQS61Imr+7ZHPyjRbmq/lMdD/s/DeMBuXHs1BjNMDLfCpXMB2Fyjl7vOja
	 RsTx4yqelfWIKbAJxVQrgiQMnBW8dKkGrY5z2p/z/vydP57ifyrvvhgbxNQ3Q2QicwRqB
	 JQPCd1gwNrQxQWMnwmwfqd7UnYXXsRhzl4eQiodgJL4tf9vofjlco+IzlIFjfggK/ivG4
	 qhS1Kkw22dwweTfSw3+X1W7Y2QsWj0VwhUKi7Vr6I5s7zdkykbJktkJ6AyPa3HPulrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796998180;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=+FjHZHtWzKdaTzm56lwD6uuxEuNVPaVEFmW+SRYPhRQ=;
	b=A7j2CWKD54YZAK1+n+EWG5oSEQiIarTM3s1yXI8Twtvs53dbGA+yQfUlUUoU6W0e2wOn
	 W/SOa58Dp5CJ0BX0YOf9FStErpIuQB+u+gAqmcjUyeIQ07wM7PbbnxlaBt06XQHtPL5MM
	 m0VzGX4/IxtQ6ei5WeYKlR9++1sdemewxtZ5Fnv2kKeKlMe61N/6xnz0CKqRSk+eDPgfs
	 epU97DJu1S+rMGCiq2sN79IOgzoPqQOQ/haBXNneLikFaWJGmvdRtShQRklEg6NjK1iP6
	 mTKBnLT+lU6N+kXUBLhXvgmITbmpcsVfwImnh2mHxbM+07fW6U/3Hhw8bDdwwwIUacg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RRUOiPew;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 635C5606A68F;
	Fri, 11 Dec 2026 14:09:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 635C5606A68F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=RRUOiPew
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90Feu925470;
	Fri, 11 Dec 2026 14:09:39 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=+FjHZHtWzKdaTzm56lwD6uuxEuNVPa
	VEFmW+SRYPhRQ=; b=RRUOiPewqWUfos2bvPVk3XrdgstLsb4PUsjL6RBLtQIX6O
	kqHWx735qsN+gibph3e4v8xyJKNQwzuWazCzDMc3zh1zJ591dIT63fuMQ1gzCppU
	V76PSJPlA+w448+2U5Uc4ceJhBkefU6I+E8pevkSwgIAunyLhaBQP9pQ4yd0Buoi
	suyj71Pyip38+rqz20Rk5fA94WEHsyDeKF6npXqLi8sLKXtgQIaec/ppqvoIXzs+
	G19DMBIlwht/AcIbB7023ahaCXRKeW9xIv6c+mFVUMuMou4ep8QZ5ABWVM6ZmrRm
	BA/2tk7Yrr4SuuMocJiw1E5RzKf9t3DR7MF2G0sg==
Received: from ppma23.wdc07v.mail.ibm.com (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uu8mg-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:09:39 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BBDuZmW1361419;
	Fri, 11 Dec 2026 14:09:38 GMT
Received: from smtprelay04.dal12v.mail.ibm.com ([172.16.1.6])
	by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jfjxuy4um-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 14:09:38 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay04.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBE9b0A25756398
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 14:09:37 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 309055805D;
	Fri, 11 Dec 2026 14:09:37 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 08D525805A;
	Fri, 11 Dec 2026 14:09:36 +0000 (GMT)
Received: from osiris (unknown [9.87.134.173])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTPS;
	Fri, 11 Dec 2026 14:09:35 +0000 (GMT)
Date: Fri, 11 Dec 2026 15:09:33 +0100
From: Heiko Carstens <hca@linux.ibm.com>
To: sashiko-reviews@lists.linux.dev
Cc: linux-s390@vger.kernel.org, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        Christian Borntraeger <borntraeger@linux.ibm.com>
Subject: Re: [PATCH v3 2/2] s390: Use static call trampolines unconditionally
Message-ID: <20261211140933.9023Ab6-hca@linux.ibm.com>
References: <20261211131643.108858-1-hca@linux.ibm.com>
 <20261211131643.108858-3-hca@linux.ibm.com>
 <sashiko-outbox-263538@kernel.org>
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
In-Reply-To: <sashiko-outbox-263538@kernel.org>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX+35d92jPzy3k
 AxUSvwpKdejkza/eIvbaDAgoXTgXcWIc02KdNrNTxGunQVyoTDcB8oZXtxOYlhqwgU8BAGQ4NBu
 VvjDQz2WD25BTACdgigPZMSnqMOlSTQpzWHE+XuCnPzJx9BCja0yTK3gVUyrUaPJWfLuW4jxIUx
 cvA7p3zV0H6IrmSGB6ZV3Mpp6INx2rmKGCEbSfm0DyulxCTeuzEGJmsKUdusy657VO4UD7jqyis
 eVpdfl4T4i1O/1BBVdtPlGfLW0cWAmswTGDr2bATjcTWbltrOhQdrnguGAnbWZeKqpY2miqqE5Y
 r+qOEPtENns8OL6XqdKBsXFyr0Sm4oV/tEdsVLzcX2G5wi5eVmSzlZ5QgxBztk//CgeEtmUf2rv
 kft4KLbNwXVY8kFKsTHq1IdQQsEzloDJqjTbIZO5IeTk5uXL6OkEtgh6VfGdSJcgGOYKh/qrqoI
 ieAW+gwm3Q3C5KBNR0A==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1c0423 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=VwQbUJbxAAAA:8
 a=8XssLH8fCXxv22H4g2sA:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: wG6lBTVj3WGofZ-nucsQoQbPbF599eAb
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1NSBTYWx0ZWRfX24AcYsZ7xXgv
 HO61kvWe4qb2U0u8SN8+WCgrJRdFWLGblQqLMGKlTTZ9SxgQl1PS1UNTgHpd0G8TQOAHj02VSnB
 P5CUrT3l7FVMT+UH2y0Knpoq9CGTvPs=
X-Proofpoint-ORIG-GUID: wG6lBTVj3WGofZ-nucsQoQbPbF599eAb
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110055

On Fri, Dec 11, 2026 at 01:40:54PM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] s390: unconditional HAVE_STATIC_CALL adds XDP trampoline
>   overhead
> - [Medium] s390/static_call: unnecessary text_poke_sync() IPI when
>   updating literal

As written in the coverletter: the first potential issue will not be
addressed with this series, and the second one is not correct.
