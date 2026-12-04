Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.163.156.1
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796397781;
	b=T6jXwiw7naAYl1i+MQzhUguVvD/jZ/NrsJrEUtQmQxE2ryQTVIeiVFIvosaN/zep1Hho
	 Zs1G0s08vfD/qNlIvcRyHoDKqSJloS2ps2EoX+0cUs1SyhPzSE5FtJtXe3E69rjVX0PUh
	 AUdAVN//egH7jBZXrslGy5JnHdibDwrcK0YoCl2Vuq3HOk9tSyK/TA5Va0O1h+8rGhJGu
	 XLbQ7y/RI6yaNiIa7lsqPV//s62SblgDMW2A2eYWWJ+fhTZ32iHnLPx4qA2TuvBNpWlUK
	 uBFvr35Ea4MOFjkuZGAtl2pNMmoo++LKn3iICSaA8Wv2tag8ZP3U+hIcWUIhggKEAVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796397781;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 Received:Received:Received:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-TM-AS-GCONF:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=MFRr/DWl30utLUOxdey1zaeiAbufIuVih1pFpOWnJ4A=;
	b=uUJA6CvCU9xeq1eqUi9N1NqdwIrj22pebaBOw2ypVEMnEx1fd9GLD2e/awHFQRF+LKb5
	 rQLFPFrGxy500JG6BHHx9qXUyFW2CWtcBkwv58vnl8ShrFA7/M8RVaonASyD9TG121iam
	 9islhZiwt6a2xiP31iD6aM41xcrzhdTaxIfRLvKa9bFJiqyWfNHlkT0DrNu1x/hRjjk6H
	 pKljNU5QkPwmZ6X18T1+b4sYn0ljBaepMM41oulSwOLXb2ikDMTQMd5ChiMQmsaRpvyvb
	 WQb8QE9fyARw7Dv3a8kDXJZNpzqcGRWdw6MD7d7GzkscegWiRN6LsCYTgYhoNnD51Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.ibm.com;
	spf=pass smtp.mailfrom=linux.ibm.com;
	dkim=pass header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=coW06Gvm;
	arc=none smtp.remote-ip=148.163.156.1
Received: from mx0a-001b2d01.pphosted.com (mx0a-001b2d01.pphosted.com [148.163.156.1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D1CA606A332;
	Fri,  4 Dec 2026 15:23:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D1CA606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.ibm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=coW06Gvm
Received: from pps.filterd (m0356517.ppops.net [127.0.0.1])
	by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYqdU2385493;
	Fri, 4 Dec 2026 15:22:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=pp1; bh=MFRr/DWl30utLUOxdey1zaeiAbufIu
	Vih1pFpOWnJ4A=; b=coW06GvmCZ7SkOAy1wcVwnXlk+6NgnuYTq+HHCzlpNuH2b
	wN+ChRDr3QZ5KjH1Xe83B6yeoldaXeCPivSwJ4VumK76aBmnkW1WmgwfIbJXHoUY
	tVleUUSvOQBWxPBApVh7Lk1+JnH0wi0jwLwRYJ537l+ww4iXcE8NC1WXCB/Vrdxm
	IC16jMSwt2UqeXs/syQ012EP9+l/ypMhgx5DINvhWix9XHwRiLPyG9AqNOwc4PLH
	v2LOsh/heXiZaYeNLJzeKT3QCkJ85GgeFZX5bkllYf9JW/Xi9BSky9cT/Yp90EBY
	H0/24KdpFAYc61ZswtseIRoDtFj9QKQaIWPzKWfw==
Received: from ppma11.dal12v.mail.ibm.com (db.9e.1632.ip4.static.sl-reverse.com [50.22.158.219])
	by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jbqgethbf-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 15:22:58 +0000 (GMT)
Received: from pps.filterd (ppma11.dal12v.mail.ibm.com [127.0.0.1])
	by ppma11.dal12v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4EYM2g2283367;
	Fri, 4 Dec 2026 15:22:57 GMT
Received: from smtprelay02.wdc07v.mail.ibm.com ([172.16.1.69])
	by ppma11.dal12v.mail.ibm.com (PPS) with ESMTPS id 4jb7h9djvt-1
	(version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
	Fri, 04 Dec 2026 15:22:57 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (smtpav02.dal12v.mail.ibm.com [10.241.53.101])
	by smtprelay02.wdc07v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id 6B4FMtjY13501116
	(version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
	Fri, 4 Dec 2026 15:22:55 GMT
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 95C0D58051;
	Fri,  4 Dec 2026 15:22:55 +0000 (GMT)
Received: from smtpav02.dal12v.mail.ibm.com (unknown [127.0.0.1])
	by IMSVA (Postfix) with ESMTP id 059F05805A;
	Fri,  4 Dec 2026 15:22:52 +0000 (GMT)
Received: from li-008a6a4c-3549-11b2-a85c-c5cc2836eea2.ibm.com (unknown [9.68.17.117])
	by smtpav02.dal12v.mail.ibm.com (Postfix) with ESMTPS;
	Fri,  4 Dec 2026 15:22:51 +0000 (GMT)
Date: Fri, 4 Dec 2026 16:22:46 +0100
From: Alexander Gordeev <agordeev@linux.ibm.com>
To: Omar Elghoul <oelghoul@linux.ibm.com>
Cc: Alex Williamson <alex@shazbot.org>, linux-s390@vger.kernel.org,
        linux-kernel@vger.kernel.org, kvm@vger.kernel.org, hca@linux.ibm.com,
        gor@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com,
        schnelle@linux.ibm.com, mjrosato@linux.ibm.com, alifm@linux.ibm.com,
        farman@linux.ibm.com, gbayer@linux.ibm.com, pasic@linux.ibm.com,
        frankja@linux.ibm.com, imbrenda@linux.ibm.com
Subject: Re: [PATCH v13 0/5] vfio-pci/zdev: Improved zPCI Function
 Measurement Support
Message-ID: <74f1980f-5e0c-4e3c-bfc2-031844cfd6d7-agordeev@linux.ibm.com>
References: <20261111162758.9792-1-oelghoul@linux.ibm.com>
 <05ba9f68-58b7-4629-9a9b-cb87fcd7eb99-agordeev@linux.ibm.com>
 <b4b317e3-6e77-4729-8c11-2882e9898afd@linux.ibm.com>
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
In-Reply-To: <b4b317e3-6e77-4729-8c11-2882e9898afd@linux.ibm.com>
X-TM-AS-GCONF: 00
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MCBTYWx0ZWRfX5CMdD1cjlvMc
 yXHZRBDBigyRoIPMfe7XxsjA34ORouj72DT9jqjXX/geTCZIsI0BooRnrSWolPWPvROdnBXWt6D
 dLaItlxkISEdBjOJoWSkLR2PpJ5PUqGNzHuRLEgZ4ZdxjQOK496GMJOVPeGerocE2AlrMJStyRx
 uyt+Bs8trwjanMO4xBhy9YEWi4bfqsPiGTHBiQAdo+1+M0j9uKg7H9amXqC3L/SIunQls5AEtB5
 SwWfYbUSrWl/zs57HbC3V+tiQug2hKJRVkPaSCC1rHw3S18HuLp5Ip5RB6BXHlsORbkQPFFJxR5
 q3O4ZQH9GU8YswyB0+05DA/XbGe2PGw3QHPeYwKMJzlMi4e/3gF78GsTuWgtfWZcKLiSO74ki1b
 zp275qIphDlYEIkUx/NRNSQsNQgN193XxnMRxmkLKmrUNAx/UC5/Ee8etl7DaUARX8PjGhKqIMb
 WO3DKuOm3pD91snanxg==
X-Authority-Analysis: v=2.4 cv=Au17T+9P c=1 sm=1 tr=0 ts=6b12dad2 cx=c_pps
 a=aDMHemPKRhS1OARIsFnwRA==:117 a=aDMHemPKRhS1OARIsFnwRA==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=U7nrCbtTmkRpXpFmAIza:22 a=VwQbUJbxAAAA:8
 a=q44vy7sB5wR_GMT3v00A:9 a=CjuIK1q_8ugA:10
X-Proofpoint-GUID: pRmm-3VK4ai1Wp47I5fc66kuEX1Ju-UJ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MCBTYWx0ZWRfXzi7tp/BqrBss
 Bpu2DRZwtFgq1muAJcL0CjIgw83rCWVq/KTX67IazxrKzMD46pJqFpg0ww2Qgj/o7PnYUIE9Wbs
 0YX/tz5ehczjdla3PlFraI7UpI+YzWo=
X-Proofpoint-ORIG-GUID: pRmm-3VK4ai1Wp47I5fc66kuEX1Ju-UJ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 spamscore=0 phishscore=0
 priorityscore=1501 lowpriorityscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612040060

On Fri, Dec 04, 2026 at 09:54:34AM -0500, Omar Elghoul wrote:
> Polite ping, seems like this fell off the radar :) Thanks!

The series is on the branch below and in -next starting from
next-20261119.

> > Applied and put on a branch, as agreed:
> > 
> > git://git.kernel.org/pub/scm/linux/kernel/git/s390/linux.git zpci-meas-enh
> > 
> > Thanks!
