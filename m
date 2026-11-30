Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.158.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796027724;
	b=dddznzKeCg5YfdlHv5Ow1H8L/bRQeUONPFd4ByRsR8uxeyQkY2CPtPpCESAk/BnjXDdY
	 BZpnC7D8vDO0/Cyd/SB4jlMKWbKQciSItuxN72vBJpAe/cdOsD4Oq9FWP61QtLeZXp1bb
	 cyHsLBVcDLGVyw+fidonogWmWVYCuh6T/3C1SrvvxjBiV/++S0U4uIWd97cyQ2q3+jt+S
	 kCIg5yF5HqB4vIf80P1IMRQ8fZGFHrnnmcCy6zahufalt4xQYcAJ7TUnnrCAJN5jJoig9
	 amDs7u8zJoZjPFeLB0+PIGkllqxg4vRLMY6ui32BNvmKD5XXYbb6msMYPOYYJfH7PWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796027724;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-TM-AS-GCONF:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gEtqLJ1QKHhDbpFUfSML2u/2YwpXnxONnxy6Q9dAZP8=;
	b=1JRRWCTyDqPk1GdPDxdFyZHhGd7s4PJP/agr7gYczYLlzWc88ANqlKNd5EOdRzKCBdp5
	 aoG7PX0DLLsxbeKmCmxGA7u4+gu0ShQSuSd8xaYXT2tORALjiW40TCKNpkL6rlfjCH+op
	 pPa+oeJzOxvm3hYyChDVubtvTjhATY83FnlVIxFuKEHFifUEFt4Iql/MyIoTtgEucob9h
	 bCrSunPL8TQb2kSLNNzN5L6BN4bSgPRKiJVeUYe/urVfYLPsbcvitivStm63fQ0jMCjR/
	 d07Z2NFdM1mi/cpkSvv7ktN14A1kTkveCBtNybJRSY7/46Qcwe9PDbjutlbboVzFjUQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ue9x5lJ1;
	arc=none smtp.remote-ip=148.163.158.5
Received: from mx0b-001b2d01.pphosted.com (mx0b-001b2d01.pphosted.com [148.163.158.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DC5A606A332;
	Mon, 30 Nov 2026 08:35:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1DC5A606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=Ue9x5lJ1
Received: from pps.filterd (m0356516.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5ZOEq2283006;
	Mon, 30 Nov 2026 08:35:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=pp1; bh=gEtqLJ
	1QKHhDbpFUfSML2u/2YwpXnxONnxy6Q9dAZP8=; b=Ue9x5lJ1E6qkCanI3wwjL7
	H96tIbFZ+rjWuFqVXv4wa9QtvZSvK5mVQmcY1RziOYP39wXyKO6c5BnRmLIuBZWD
	HT8sITr4+8OFsFlgK1+ZJa3xvPOkrIKYlpygZs5sem1h5rcAuQR3w32XzcXPbfqB
	Wdz2yN64sEXFEwA065hZX6tliqLWuHLqgQAaxkyilVdFQ2ORHmzy0is1IAP7UmxL
	slPNQpevrdG4jE8i6dSFwG78yg0dYCUD9QjowvFqYECnfJQ9tfbmXZRtogX5KIHu
	oGY1yl03NqICzfbVK1xXKtH6qj9VzebOlIiZlMll0pfI55bAvM0k4n8n5rAQ1z2A
	==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4j7mck6uc5-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 08:34:59 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6AU5JUUn3769562;
	Mon, 30 Nov 2026 08:34:59 GMT
Received: from smtprelay05.wdc07v.mail.ibm.com ([172.16.1.72])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4j8byxux7p-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Mon, 30 Nov 2026 08:34:59 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (smtpav03.wdc07v.mail.ibm.com [10.39.53.230])
	by smtprelay05.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6AU8Yv8b30409338
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Mon, 30 Nov 2026 08:34:57 GMT
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id A8EBC5805A;
	Mon, 30 Nov 2026 08:34:57 +0000 (GMT)
Received: from smtpav03.wdc07v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 7D7F758054;
	Mon, 30 Nov 2026 08:34:52 +0000 (GMT)
Received: from [9.39.21.33] (unknown [9.39.21.33])
	by smtpav03.wdc07v.mail.ibm.com (Postfix) with ESMTP;
	Mon, 30 Nov 2026 08:34:52 +0000 (GMT)
Message-ID: <38c4aaed-3cf6-43d7-a6b8-845f809a4ec6@linux.ibm.com>
Date: Mon, 30 Nov 2026 14:04:50 +0530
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
Subject: Re: [PATCH RFC net v4 0/8] net/iucv: serialize the HiperSockets
 receive path with the socket lock
To: hexlabsecurity@proton.me, Jakub Kicinski <kuba@kernel.org>,
        Alexandra Winter <wintera@linux.ibm.com>,
        Paolo Abeni <pabeni@redhat.com>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>
Cc: Thorsten Winkler <twinkler@linux.ibm.com>,
        Simon Horman
 <horms@kernel.org>, netdev@vger.kernel.org,
        linux-kernel@vger.kernel.org, Nagamani PV <nagamani@linux.ibm.com>,
        linux-s390@vger.kernel.org
References: <20261114-b4-disp-fc0634a3-v4-0-f96c506447ce@proton.me>
Content-Language: en-GB
From: Hidayath Khan <hidayath@linux.ibm.com>
In-Reply-To: <20261114-b4-disp-fc0634a3-v4-0-f96c506447ce@proton.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX4tO58WZiFtll
 CDcZ8xIDefzlyaCjD3Iw64Edj+uAvJo8fI/GWZd7b4db8R/KK51i2pjrnST8kwN9uR4s63hNCEy
 VTGMrmK/mLDT9pg2b26W0bQ5TZ74DOI=
X-Authority-Analysis: v=2.4 cv=MtfHeGae c=1 sm=1 tr=0 ts=6b0d3534 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=Y2IxJ9c9Rs8Kov3niI8_:22 a=sPZjN-opspOW5t5DyPEA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDAzNCBTYWx0ZWRfX6MqD01wFHBCF
 UVqoB09cBawyLikjS2u3FjcTHjDwjdEs4BuaZsoKdxqB00R+tAQJrCYnWVDKQVwWmOUZv4r5RPU
 QILVpfk1zicxbpMePDmTbBMrpBrolIBNmy83N0uvVRQioi4Zz7d8nWDGFvTGbY5lk2jOTVB0ezI
 V9lyhcSzek2Z7V2BfVZY7NWPGeSxhJ4RQTz7JBb5pQHWnYTOrHZXb1txspbDKpa84g6Z5igV0Um
 ugXNyEDFVAsyjeyNZYONc3uIORr7sSOx6vCtBZ1Lqv5I9XzHV17lON8briD1BX/kzfo8q3HpAEK
 Wx83aIijH0rt1X1Uag8twmp4MeUsNkyVSeCZ/6E5b5rJl/MnO3rcQsDb4QCDoEJ8KAKaeZoVDSC
 C9pLCL07br1LvbBdhqXLtdJMrhz43YDVzwLalgmW3LnClqEM3u36PH90F1V0df9KVAAqY3WNi0J
 6dSQQiyOt7Df+LKCwSA==
X-Proofpoint-GUID: nKmCgNe-sLRKogEGzjdqtwAJi8Mbrgb6
X-Proofpoint-ORIG-GUID: nKmCgNe-sLRKogEGzjdqtwAJi8Mbrgb6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_02,2026-11-27_03,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 bulkscore=0 malwarescore=0 spamscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 lowpriorityscore=0 suspectscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2611300034

Hi Bryam,

Here are the Stage 1 v4 patch series results from the z/VM machine.

One z/VM guest with two HiperSockets, 7.4.0-rc4+, 4 CPUs, 
afiucv_test_locking_hs.
Baselines in brackets are my v1 run on net-next.

   sk_shutdown      0 misses / 97678 cycles     (565 / 7281)
   shut_rd          0 misses / 148 cycles       (32 / 212)
   recvrecv         0 backwards / 4.2M words    (3917 backwards)
   rxclose          0 of 127 races              (51 / 906)
   fin_wake         32086 EOF, 0 ENOTCONN       (ENOTCONN 13627 / 13627)
   msglimit_bound   0 lost / 16470 cycles       (1 lost / 6297)
   backlog          0 lost over 312602 windows  (guard)

msglimit_bound also ran three times for 300 s: 41234, 41393 and 41226 
cycles,
no data lost in any of them.

KASAN + PROVE_LOCKING + DEBUG_ATOMIC_SLEEP: no report from any scenario. 
That
is the control I expected rather than a result, since stage 1's defects are
missing locks and show up as lost data or a wrong errno, not as bad memory.

KCSAN: no af_iucv report left that this series owns. In a v3 run I did not
post I had 19 reports between afiucv_hs_dispatch and iucv_send_ctrl, and 
they
are gone, so 2/8 does what it says on the z/VM machine too.

Note: KCSAN has one af_iucv pair left, 22 reports: __iucv_sock_close against
afiucv_hs_rcv on hs_dev, read from the NAPI receive path and written from
close(). 1/2 of the two net fixes covers it, as your cover letter says.

I went through the series as well. Two questions on 6/8, neither of which
should change behaviour.

In afiucv_hs_backlog_rcv(), on a data, SHT or WIN frame dev stays NULL and
tracker is never set, and the netdev_put() at the end still runs. Harmless,
since netdev_put() tests dev first, but should it be under if (dev) rather
than passing the address of an uninitialised local? The rest of that 
function
looks right to me, including copying dev and the tracker out before the
dispatch consumes the skb.

afiucv_hs_backlog_add() reads sk->sk_max_ack_backlog plainly in softirq, 
while
iucv_sock_listen() writes it plainly under lock_sock(). sk_acceptq_is_full()
uses READ_ONCE(), and v2 had a WRITE_ONCE() in listen() that v3 dropped.
Should both be marked again? KCSAN did not report it here and a stale read
costs one frame of budget, so this looks like annotation rather than a bug.

On your question about 2/8, and on the stable tags and which tree the later
patches belong in: Alexandra and I will come back to you on those together.

Thanks,
Hidayath

