Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796312381;
	b=0t8KhOzvW2JEIQQOBsZ8p8gVBfOn/WiWWGrCGjBqOOw1/W7VxzXNLTlx9LrDslLbOIVk
	 75Q3Vbwd3jIwdJJDYZG19O/kvdZtI0hYBUd94p4TPlBOmXAyXFm2qf2sHC14pxTSt/AkE
	 qVc2VtEMXZwdc8ttiSb6vQrPkvaEz28ZTL8yvhqI7GgB0FIRSqS8+7quqPnaAJ6r07TMD
	 6MLtAoK74fgjn4ASnF23tMR2qIyy4fPsS+ohQviHZXXeUOndQlyy6y+up/kKBOY1e4GAj
	 BJ9fAe1KRFrExwQQBXBE1+EL9O1ir3bdMatjYxyoFiJjlvvSzmZ5b1cjERnsr4I7VyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796312381;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=+hTomZnbqpsxrp2IrySY6ypgUVzVnBxRxoO1dz9j7Bc=;
	b=YdUh3b+B5Djhv7QYYcHdQPhr4+t+oL3TNYono6c9zvjWQEwGgmhizeLuCjY8NXspDc2o
	 70Pzxd+sfetA1/uhKDaWcX+WVall5T77/2Do8s1j92nCWhgObC2qxn8o5jdPZ3R84qke9
	 m/BIvb3ExMBGcYjaUihIOwwpurerNPjkLnyqXa0RaEDYFaejkbn8Bnwmbs4h1Hck6URQl
	 NiWwcni/oKaScOCDgUVsDwQYDCipzeSIHgyS4B7DTxlyJeOjux9OoRyx7Yb4X02rlPbsa
	 xZli5Vb/BlDfisA/VUpGqEglExs1Ye5RtH6+IV7hiFIOIMH0MmUcDCu9NvWfwJABIqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAyIST2X;
	arc=none smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84902606A32F
	for <linux-s390@vger.kernel.org>; Thu,  3 Dec 2026 15:39:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 84902606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AAyIST2X
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1aefd1bf74aso892614c88.1
        for <linux-s390@vger.kernel.org>; Thu, 03 Dec 2026 07:39:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796312381; x=1796917181; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+hTomZnbqpsxrp2IrySY6ypgUVzVnBxRxoO1dz9j7Bc=;
        b=AAyIST2XrDrB1XbEULalazBmFrTx2h8Mw4/nW1GLBGPcPLx6WPmCnw2HfZxm7uOTMx
         vR609MMvogTk+NqwiSTHtOKftOCStOet/dqVFZIWJ1XMKnMtPzFE2X4BBj3Wa9WYosJB
         RZpOp/9UvSrjDZPSZ5tuWkHTCIwa4tpy0dz6Z//u7Xz55aEBYkNz20RyENgIDqvtLYpE
         IAUtQ5AX8VBWukpwObqZNWXrqEqZIx7oYVPtW82Wwhpl0uhgVkEX9Y8Ov3sRfD4hJy+H
         wPIYlMTnPZ0v6KyfSwdg0MyK1uT6serYN0Pae70TzrB8GHQaoc0xFew0CmHhEqUp7Cu9
         7exw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796312381; x=1796917181;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=+hTomZnbqpsxrp2IrySY6ypgUVzVnBxRxoO1dz9j7Bc=;
        b=xWQt8s6B5V8bl1bHq2tyQPSF6KOGEEiPNqRRcZEz2lh8t6Xu29QZMVr/bRZOWd+uKy
         i0/86QCWvV76txETQSjkJFMVBDwohUqmd2Ltc/mo09OzenE7nuF2Hyv+4MG/l8F2Ra0G
         HTF6IkuqzzdrkZ1X6T39n822OBiss4dLd1Xyc8FFnIFwU8GtxAEJUcJ+pOAhclR/ZPYW
         V9RyEWqCiAo8ROBS4DRh7Rapo1kdT1h9ZEss0bCeAIZsgMMcuoevuzEujPjTpRdlFxu1
         zvoOHqBvxmwmVOwsKwjYiuUHpRQrlfBHHeBbHdAdoWVw+DbJS2myHv3OUYAJOpuSUktA
         jDMA==
X-Forwarded-Encrypted: i=1; AL+hErGz1pPSdjSUgwmrroGnZMI2Z8WRbIwFC9010v4XFnSC7iccRug/A+TRWhlAh8Ro59dVG1SK6wqVdiDL@vger.kernel.org
X-Gm-Message-State: APuU4Z9U7HV9p+/h6CdkFFuaiRuXqj/XoYDZIB0fT8AogwLp58VSLqAF
	5MgEhXc7QY/WUJVz39vY2jM9AMOLLZ80FC1P6eSLvLyjKxUpHfHEst+s
X-Gm-Gg: AZFdTZdcSLasxLsocYcfUgD93WtFzE/CP1bSewNR885vU1WN6eCCskpSrhDvGkf6yVg
	cL59BeehNRafzXtCQIp676jOOgUeHo1T+U8GtvWgLAr6JCuHPXMXaSd8qJdwEvVdILlo8IOn1ya
	zNLx0CDLFku/ezAHdR/6IaQH17PG8K3ZmguIrgnl67BkA7ZnFDTtsw2MLL57w7q57ToCZ7TjCy/
	EQyd8aBBnzjkeSRaOWwBQnMasx/b7gm5ukCpgf0cX5xZOURmufgUi989yf09P2hOhs8hz/sXVd7
	O4zjUNBMm0Uoe5NwAkV5C7S3OxH111vczMcW/RXqO3M0z9tGhJ1pLkeGOSOCSdNSndGelu7pEgx
	lKd2HZIfVm1aMs29RWFmGwLwxff6virr2qi4zmGaMsUrHOqZFqI0AQhHrW5uu6yi3xWx+0x1U0y
	TWatb09PjgSGs/fI5L7B0C+P1RQtA6bPiiiQUFG5VWnPT6Zt1U6iCofxeNA3sCAK8rEzWxSd4mG
	aGU6BBEbYOr9aCric/vcZGHGa33xibMU4wAIsL/kADmAco6XtF9MqdGIux4CO2ebV8wm1GGOkRn
	hWVvKuQ30nJx99KP3dEvasLTb+++p5emiPleWC+ucZLHn3tHioRFKKTC5BAhEPdztkM//Wjhm28
	KuRG+YotEQMC1tLxVSYuUR+90m5KWuOGsR3mcxiA=
X-Received: by 2002:a05:7022:294:20b0:1b5:6e28:a2a6 with SMTP id a92af1059eb24-1b5ced718a2mr1943770c88.9.1796312380439;
        Thu, 03 Dec 2026 07:39:40 -0800 (PST)
Received: from zorinLS.. ([2804:19c:2591:7000:8394:f950:9202:6c9b])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b562a82b3fsm129329352c88.5.2026.12.03.07.39.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 07:39:40 -0800 (PST)
From: Ermenson Junior <ermenson.sec@gmail.com>
To: alibuda@linux.alibaba.com,
	dust.li@linux.alibaba.com,
	sidraya@linux.ibm.com,
	mjambigi@linux.ibm.com
Cc: tonylu@linux.alibaba.com,
	guwen@linux.alibaba.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	netdev@vger.kernel.org,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org
Subject: [PATCH net-next v2 2/4] net/smc: check the ADD_LINK_CONT send result in the server rkey exchange
Date: Thu,  3 Dec 2026 12:35:12 -0300
Message-ID: <20261203153514.1440337-3-ermenson.sec@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203153514.1440337-1-ermenson.sec@gmail.com>
References: <20261203153514.1440337-1-ermenson.sec@gmail.com>
X-Mailing-List: linux-s390@vger.kernel.org
List-Id: <linux-s390.vger.kernel.org>
List-Post: <mailto:linux-s390@vger.kernel.org>
List-Help: <mailto:linux-s390+help@vger.kernel.org>
List-Subscribe: <mailto:linux-s390+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-s390+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-s390+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

smc_llc_cli_rkey_exchange() checks what smc_llc_add_link_cont() returns
and leaves the loop when the send fails:

	rc = smc_llc_add_link_cont(link, link_new, &num_rkeys_send,
				   &buf_lst, &buf_pos);
	if (rc)
		break;

smc_llc_srv_rkey_exchange() discards it and goes on to wait for a reply
to a message that was never transmitted, so the round can only end in
the wait timing out. Make the server side behave like the client side.

This is independent of the bounding in the previous patch and can be
dropped or deferred without affecting it.

This patch was written with the help of an AI coding assistant (Claude).

Fixes: 57b499242cb8 ("net/smc: rkey processing for a new link as SMC
server")

Signed-off-by: Ermenson Junior <ermenson.sec@gmail.com>
---
 net/smc/smc_llc.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/net/smc/smc_llc.c b/net/smc/smc_llc.c
index 818dd84e720f..e41011d19b73 100644
--- a/net/smc/smc_llc.c
+++ b/net/smc/smc_llc.c
@@ -1400,8 +1400,10 @@ static int smc_llc_srv_rkey_exchange(struct smc_link *link,
 		if (timeo > SMC_LLC_WAIT_TIME)
 			timeo = SMC_LLC_WAIT_TIME;
 
-		smc_llc_add_link_cont(link, link_new, &num_rkeys_send,
-				      &buf_lst, &buf_pos);
+		rc = smc_llc_add_link_cont(link, link_new, &num_rkeys_send,
+					   &buf_lst, &buf_pos);
+		if (rc)
+			goto out;
 		qentry = smc_llc_wait(lgr, link, timeo, SMC_LLC_ADD_LINK_CONT);
 		if (!qentry) {
 			rc = -ETIMEDOUT;
-- 
2.43.0

