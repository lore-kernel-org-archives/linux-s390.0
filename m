Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994531;
	b=2IAnPsEP6jhZG00uGdotnkpiZwkQzgLV7NdLuNVnOELDxNwOUMm27VlYS97qTfzL1E5u
	 qseJYODqWMf5HvNQRzlfhfccCl7TIKgpu1C+an89ZqLrW48tvK1gpNxrp8DQBlx/QsIwl
	 y4YiqKg4ToIz90a0QZKfXOLlRrvQ8HkE8AtNlXpQjsffPYTs4lj6usr6CMsRbkmsWM9WO
	 d3q6Hr9xDqhipReSUwnmJLHoKdOA3UcUfN9Xwu1G1UhV8l0KCkW9P52w1xSlzbBVFjiAM
	 +MsnWL5DoKXRaoJTqkZKQpDjslwIWdoLCSCDIL95rbYypWejkDwd9Ro/U10hVnv8B5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994531;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=AkdCbZV9WhsxLrc6j9yFZmaeUK725VsmFxeoijk88Ls=;
	b=wEnRTEnEGN4hh8Qjh6VwI4pOtD/D9kXcedxLpDZXF+B7LugiHqczQZbE2uStALQNlOEG
	 NlBGC28RQAdHqoOPsgZYo9TKibYK4iw91/e5WbIGst2gIzW8dKn+Ro+ulLCVY0BOUj72d
	 uaoBg9LyZYy8oIae+s5JQq4ME1a2PdDCHPsj4CbEZ3hdL2ese4s+Ml9PB/U1OMg7DCefY
	 DGB0rCrVVId9M0PXmMd6k4l8qBB0Imylmyc+AgNuYFL2zpm5v/A4X5bj3OVfB164Mjgk4
	 Q5gRyau4KFst49mysSD/yrdbRgnWym10QtGXcW3oP/vdRUFrXSczV7bwu1+70upnYsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=j2cBbxYo;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3479D606A31A;
	Fri, 11 Dec 2026 13:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3479D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=j2cBbxYo
Received: from pps.filterd (m0360072.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB90dk7926164;
	Fri, 11 Dec 2026 13:08:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=AkdCbZ
	V9WhsxLrc6j9yFZmaeUK725VsmFxeoijk88Ls=; b=j2cBbxYorp0t5nshwhnhBr
	LJoHnXulcI0e1E8MDfwmJieQ/LDVmCMa2azoga80NE1aoY2n/qFa/hBL09hgUUcT
	YCacUaXISdip3AubVEFaKyJqokLL5D39l+bwGDxTF8bJCrPUrnQ7LkSdcdE96Gwu
	Jm3kjy/AFpeVwPEGSvKCYFXhoi3gJOqeGZMfdUqBBiu4Qj25zWzRl11WBbQ08Xea
	w4E13FfOD9dYw0nVljWra+KkO4dffvbzwIOqdTAS1Q04VLCwxF1awoDSCue/ZyRZ
	CILPJ93suJeqoOAYLU9puhLWSpxIiMzhv3FMty5rAsu+7tnChvXTdYE2eqC2lIRA
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4je78uu15e-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 13:08:31 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8nHhV268254;
	Fri, 11 Dec 2026 13:08:30 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jfwhecsnu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 11 Dec 2026 13:08:30 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (smtpav06.dal12v.mail.ibm.com [10.241.53.105])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6BBD8S1s6947476
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 11 Dec 2026 13:08:28 GMT
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 6D9AE5805D;
	Fri, 11 Dec 2026 13:08:28 +0000 (GMT)
Received: from smtpav06.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 3D94A58055;
	Fri, 11 Dec 2026 13:08:23 +0000 (GMT)
Received: from [9.43.68.40] (unknown [9.43.68.40])
	by smtpav06.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Fri, 11 Dec 2026 13:08:22 +0000 (GMT)
Message-ID: <b2b5d697-8f1b-43a1-9a10-fc68f361c885@linux.ibm.com>
Date: Fri, 11 Dec 2026 18:38:21 +0530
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
Subject: Re: [PATCH RFC net v5 00/10] net/iucv: serialize the HiperSockets
 receive path with the socket lock
To: hexlabsecurity@proton.me, Paolo Abeni <pabeni@redhat.com>,
        "David S. Miller" <davem@davemloft.net>,
        Willem de Bruijn <willemb@google.com>,
        Alexandra Winter <wintera@linux.ibm.com>,
        Jakub Kicinski <kuba@kernel.org>, Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org,
        Nagamani PV <nagamani@linux.ibm.com>, linux-s390@vger.kernel.org,
        Simon Horman <horms@kernel.org>,
        Thorsten Winkler <twinkler@linux.ibm.com>
References: <20261203-b4-disp-8029c32d-v5-0-0bce531e20d0@proton.me>
Content-Language: en-GB
From: Hidayath Khan <hidayath@linux.ibm.com>
In-Reply-To: <20261203-b4-disp-8029c32d-v5-0-0bce531e20d0@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX8r+R6eR1pA9I
 0ghO2YIyJnYoGHT+9nHgFLYYSLL/mFtaNXxozlVnnFFG1wgdwj5xISd5204xtkj4sspjusH4Pk9
 lzKIjBcPbxklYkls/qgvFxxGOPRNTtTyCk/nPSVTdYAYveVOijJ54eDvIo2R68LKHiBl+mQY2FM
 hQqXppSw6rMmxMqLOyFo3JtCg1YoycP0RJYbkqCXsQ+LogyvYnmnzhpZX4LY5K+zXOdTnR7HHKU
 QWTNYLEe4bVHCKIyUIXDUfF1A2dhXo5U5dOcAuTUGW1BWUfxuqjVgBi8lk6JJNJeu2VxZXWSRem
 EJPo0O7YaklvGOlPWYpmqD3ADBhfapSo6NIwk4uEGapbD86NhsKJkyabAjQMdRvhGztCslZL9bh
 QNV+XVHcPEqXNrF59jppDl5x2xubOqzthWx6vGGzukQZVt49hxODTt5jucPIZuBFYm8bRCFZOYE
 46jXenJwpOqurM1nKWg==
X-Authority-Analysis: v=2.4 cv=Wv2+otfv c=1 sm=1 tr=0 ts=6b1bf5cf cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=RzCfie-kr_QcCd8fBx8p:22 a=s1yoCb5qoMc9MF0NZOAA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-GUID: hy7-ySbS030FFQqPCZIaqx464z2SeJ2Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX53Zyd+zgs+PP
 RiMdOD7L1NjQAl+TPMPf0KRBMeTqFDC+nYxjw/8mOS6JsxHda35SQtjspoNPN0hyUnGIGPJ1bJ4
 LCIa0/nv9yk0Z1pmxPDXe20hzwWN+JQ=
X-Proofpoint-ORIG-GUID: UGQ_axgC1e9Bgh4FyQDEqQ7igsImCNGB
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 impostorscore=0 malwarescore=0 adultscore=0 clxscore=1015
 phishscore=0 bulkscore=0 spamscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

Hi Bryam,

Here is my review of v5, patch by patch.

I also went through the Sashiko findings: of the six on v1, the
missing Fixes: tags, the parked reader's -ENOTCONN, the stray frames
charged to the control budget, and the SO_MSGLIMIT-in-IUCV_BOUND
budget mismatch are all closed in v5 - the last one by 1/10, which
takes one of the 2 options Sashiko proposed. The repeated-SHT one is
covered by 2/2 of the net pair. The refused-SYN child leak is
pre-existing and out of scope for this series; it is covered by a
fix we are holding until stage 1 lands. The v4 AI review items are
in your v5 changelogs as fixed. Nothing unaddressed remains that I
can find.

Per patch review:

1/10 - no comments from me. Alexandra has reviewed it, and my runs
     cover it: on the z/VM guest the option was refused with the SYN
     still unanswered in 128 of 130 cycles.
2/10 - no comments.
3/10 - no comments. Verified on hardware, z/VM guest: prompt -EPIPE
     in 595 of 595 cycles.
4/10 - one note. This also changes the classic z/VM transport -
     recvmsg() and the sendmsg() memory wait are shared code. My runs
     were HiperSockets only. I will run a classic IUCV test between
     two guests before this drops the RFC tag.
5/10 - looks fine.
6/10 - no race left that I can see. (For later, not for this
     series: deferring all frames while the socket is owned would
     make 7/10 unnecessary.)
7/10 - no comments. Verified on hardware, LPARs: 59779 cycles,
     0 misses.
8/10 - in iucv_sock_recv_skb(), when the state is IUCV_DISCONN but
     sk_receive_queue is not empty, please read what is queued before
     returning -ENOTCONN. Your mdelay test shows a call that returns
     -ENOTCONN while a byte is queued, and the next calls then return
     the byte and EOF - the reader should get the byte first.
9/10 - no comments.
10/10 - no comments.

Thanks,
Hidayath
