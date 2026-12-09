Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834830;
	b=3NoyWH8fU7cd+AFDXyOCvkn4aR9d+x26yQd+dNV8607k4OTDxlvRRZ7kKAVL/NjyPLJ9
	 d62+9JzHzTUe63YdmoPHmz9+JgAtTPlI+pp+PQ9eWSZle35GrJ14KSI7NMBqJzDio+6iE
	 wTEK67wJagrxMA7QkaEbqqW8wpskDe9HWghdy/Sa6KPXDQRwkc3sZ709Vaud/RWqfvV5T
	 0uMc2tky8JdQgln8ER0Ms+5uYRIGGNW1MHUUXTy9r4OEHFr7wTDj+6ovnv1qAUkqANndM
	 0dpqzy84KMVq9lj3hgw4jG0l9j5iv9WzSmVWfhqmTDZKUiinppQiozXPj1y8ky+usrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834830;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Reinject:X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3+ux1Sw0/RRticAoNFucm6SBgIRu7Fp+Oe/huzI8Vfw=;
	b=SpcBZMv2ZHcinLBE99NYkr/hilNMhQdX2uFdHBQmLxN3Z6Wd81gfDwCW4aJkgsqTtyoz
	 4zVcmrHbnkPA0YnePFC6Fxz52G6EgemfkBGWI3cLT1XYkaUXFZYaXSumdz70sSCx4ri2L
	 0lICKaSHmn0Pg4iWt+EdbzKh7Fevq0QxbAUNJXjwXRKFkxnTSHxsmh4ma1ZFU6zlLrXhi
	 REFBet8KLMRRUFTSSOZitUKPv9BqhjeCtSTUMW0Gwoz9+srHeMg3VI4JtDFwDyHVIEPJM
	 GUG5JZ/5TMTcKryfev4MQyclZV1Bw5bJhMsluKSo1bSUKWqubRYZBFcHFZn1U4ZAiOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TCLKz04n;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F585606A32D;
	Wed,  9 Dec 2026 16:47:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F585606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=TCLKz04n
Received: from pps.filterd (m0360083.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9FdhGj073256;
	Wed, 9 Dec 2026 16:46:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=3+ux1S
	w0/RRticAoNFucm6SBgIRu7Fp+Oe/huzI8Vfw=; b=TCLKz04nww/+ThS0iA2yBQ
	YqQV1Td79PJ5+Gg7SqmD+mzLqxnJV/ZCHB3NeT0fX8vJu/TUsc5FtYypR7BW+0Mz
	cEraenkomjaFIjFZMlCtdpsCoa43JoljfbCshHLC/rP6o01LHXnJNcZ19fuPxZ2i
	a3KbzNWhiLkiPsO49oMOhhiGfGyyJXigoYiFKtLrZMf0JwBOqfeek0FC91qDTwn0
	XQ2hgS87+oXhRQOYTpS63x/D6T0UDW2YKLQ1IQGTI908tDkW5MYx2H3/IYpKzbeX
	xs3wDVxlbwJjRu5WhfW6BWObD9yy2T/+C34tQIe34PoZDsm5RnS2Iim90+ITDoEw
	==
Received: from ppma22.wdc07v.mail.ibm.com (5c.69.3da9.ip4.static.sl-reverse.com [169.61.105.92])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jca43cqy3-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 16:46:49 +0000 (GMT)
Received: from pps.filterd (ppma22.wdc07v.mail.ibm.com [127.0.0.1])
	by ppma22.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B9GYTt11052807;
	Wed, 9 Dec 2026 16:46:49 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma22.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jf0j6a5tu-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Wed, 09 Dec 2026 16:46:49 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (smtpav03.dal12v.mail.ibm.com [10.241.53.102])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B9Gklvt10617452
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Wed, 9 Dec 2026 16:46:47 GMT
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 5D18F5806A;
	Wed,  9 Dec 2026 16:46:47 +0000 (GMT)
Received: from smtpav03.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 99DED58056;
	Wed,  9 Dec 2026 16:46:41 +0000 (GMT)
Received: from [9.43.105.115] (unknown [9.43.105.115])
	by smtpav03.dal12v.mail.ibm.com (Postfix) with ESMTP;
	Wed,  9 Dec 2026 16:46:41 +0000 (GMT)
Message-ID: <de841ee2-eb23-461b-9bd9-35bac6e9adbb@linux.ibm.com>
Date: Wed, 9 Dec 2026 22:16:39 +0530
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
Subject: Re: [RFC] net/iucv: af_iucv socket locking - accounting, and a staged
 plan
To: Bryam Vargas <hexlabsecurity@proton.me>,
        Alexandra Winter <wintera@linux.ibm.com>,
        Thorsten Winkler <twinkler@linux.ibm.com>
Cc: Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>,
        Alexander Gordeev <agordeev@linux.ibm.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
        linux-s390@vger.kernel.org, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20260724222917.134769-1-hexlabsecurity@proton.me>
Content-Language: en-GB
From: Hidayath Khan <hidayath@linux.ibm.com>
In-Reply-To: <20260724222917.134769-1-hexlabsecurity@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX99NOEBo9g2cc
 kW5xN1DMu5B3qg63WlTVVwa2DeFjw8ENEPKMO6umc5Rs4Qv0UY1coT+RMwxxVVGDsk+WE/WjooE
 /IjfGsWB9W17jFgJQs4F0hDDX3v8/Tjmwuys7YKG/hPYYfqD6szdUw2x/h1QY2UH72pvl1wgHNd
 89KpXTr+Ku+nd1SR3PNrdH4uiBheKUPYMWXoYk03kMb21HGzXcZYnTAI4z2Es6Gp+KyC4CNjpCT
 OJbPVFj11+53Em3h2oikNNUr7oiJVoLBuoTo4roKVQgmKX5xw5Cm+HLwzTiM/7lmN91FbmLrpFS
 MKGm0GzarplTD38zwctWVcxav0e8RwwWuiB3j7Bm1x2iKs4Lb6d10EC+kVb+mmXCFqk9/HkuRyA
 7vKNqptcPmI9SGcFKZSlqygv7h3nd5zLws91/NAnj9a7lpRETg+9LVQni3NuNvedCqAZzZiS7lY
 RRYta8d6c5MV6x7LyKw==
X-Proofpoint-GUID: NyhfN35qYnvt0FANg3B1EPfOEIRFhlEl
X-Proofpoint-ORIG-GUID: tS3iFFGE5JKuXLxokTQhAERstfDln3Mt
X-Authority-Analysis: v=2.4 cv=fulJ914f c=1 sm=1 tr=0 ts=6b1985fa cx=c_pps
 a=5BHTudwdYE3Te8bg5FgnPg==:117 a=5BHTudwdYE3Te8bg5FgnPg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=iQ6ETzBq9ecOQQE5vZCe:22 a=ioiVFJDmUxmbxEDgizkA:9
 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA5MDA2MSBTYWx0ZWRfX0U0YgdfR2k5K
 XaTzaaIIKD/zawnYDRdXBGXUXxm9XpKZTKOWkSkJSw3oS2J/BxhqRMrBk6OH8WaDIzMgcFNPmjL
 yMmgGP4CXf2rZ/HxdFm46njCyl3PlNE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 spamscore=0 lowpriorityscore=0 phishscore=0 suspectscore=0
 clxscore=1015 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612090061

Hi Bryam,

A short update on stage 2.

The reproduction work on z/VM is complete. The premise of the RFC is
confirmed on hardware, including memory-safety impact (a KASAN
use-after-free on the IUCV path) and functional effects in the shutdown
and listener teardown paths. The runs also confirmed your earlier
correction in the thread: no checker can see the sk_state races, since
the field is volatile, so we added functional oracles for those.

Stage 2 will be taken up on our side. We have drafted a design that
covers all six callbacks, including rx and connreq. The reproduction
results change parts of what we discussed in the thread - in particular,
the sever and free of the path have to be part of the deferral, not only
the state store.

Thanks
Hidayath
