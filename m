Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795893453;
	b=dVumSnlRHvd/+4ek01Lx8ml8JDK8an/UO52OlPbvdXXwVMVxXAvqcOnb3BX/oSLKlFl6
	 hqSs8kgibaNOjyHsED7nq9BehVXFz48OkU/V8h+xtXATzz+Es+XWfNBoQF42Ftd11y4EL
	 xbSReB37EsmWOcG2kh8aNjTXfs/kV0jtwKLW43G6/M0mKRWMLzHVAWUJgqFFMuvXi6Lgq
	 koIwvA3urzl7bGE0LwivZLRZNpIoKlnNeppaGx/DMw2Za4blJqkp24otyUsMIhOslYTC+
	 0nwJl5Sbroa+eIC2EZGXNtFt0gEqFZoRKQA0JO7sbeWo3cBa7Ly4r2TiI9z2+UyzHOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795893453;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=h+OpZuk+FGZzrjWr47NJ4gZQ963s97nZQCxQhq1O2AY=;
	b=IqArwcvuh0/d7GiiFdCmI9v8Xch95gK7A3dpTsDj+4ocRhl3iq/4k4FcQ6SVv1XDOA69
	 C65dnNBZSI2hPRONdBAjosBuLy8h5k++JeRNaOlADFiTd6dFRZMYsxGGrSWQxk4PAKn23
	 n5KyV8w87UNx6RkgSEsb8eG+qKgKM37Jz7y9WWDq0NRhExLaWN4K6rA+f7/PGwgkSAhdZ
	 ePtf8XC3cc8j9CoPQRxxYiPdH/qYAd/sj4ky9SNyIXErsCzH7HiBgPaT+NJgycwJGY42u
	 9/cB+pIsYaixf0B/gzG8MvCvevyeXDiPSHt9YQi5vJR6ODV1Y9Zn+y90cfQQnwxQpNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=stellman-greene.com;
	spf=none smtp.mailfrom=stellman-greene.com;
	dkim=pass header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AFJ5oKHu;
	arc=none smtp.remote-ip=209.85.160.176
Received: from mail-qt1-f176.google.com (mail-qt1-f176.google.com [209.85.160.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98000606A321
	for <linux-s390@vger.kernel.org>; Sat, 28 Nov 2026 19:17:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98000606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=stellman-greene.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=stellman-greene-com.20260707.gappssmtp.com header.i=@stellman-greene-com.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=AFJ5oKHu
Received: by mail-qt1-f176.google.com with SMTP id d75a77b69052e-55c4e670fc6so68808331cf.0
        for <linux-s390@vger.kernel.org>; Sat, 28 Nov 2026 11:17:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=stellman-greene-com.20260707.gappssmtp.com; s=20260707; t=1795893451; x=1796498251; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=h+OpZuk+FGZzrjWr47NJ4gZQ963s97nZQCxQhq1O2AY=;
        b=AFJ5oKHusF5vvk5vu+no/sehvZCKlvIrqH7ZP2K0MMpvtA+M4cE2S+Vj+l8t7/IdxR
         5bG5zIOV6/Q5Gkq849/WPlyqRuihasm4O3ZPDuypd7Boan+h/NcFGU9zK7mtn+Ekie5V
         g32KHuOp1SBSVkEK9biiUGDlgz+DXcxGqe14UyDL71Ihv1bHYiPwXduIVPacbIV68iz7
         wwHAL2KlvQRM78YGpdwNe6KNT2zO6eXrRUWGjmRNJMDLWwoD2Na+X0QFbUy/IXWiNP+q
         +Ae4V3sRfz4VtxiA3cpCRwcQEIxZuDlvw8EaUZJzN70O/cjLUDvMOLfUP06esHrewzRM
         yXhg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795893451; x=1796498251;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h+OpZuk+FGZzrjWr47NJ4gZQ963s97nZQCxQhq1O2AY=;
        b=bwRBzp+t7u45sM15T1TdVldqKhLs6ZEfpn+npkQBaXtr6V00QPuaHrS7affbBLkwrN
         TplRpqIN3xuVFzbRuWvDy/Z3dF06sAC80jupw2jQIzE4mWIGVt3re6s4shfDH/gEKpL6
         AHj7dlJ/EKFz5qrWblJ7ZEluJPro0voZ6KOrrkluoqu/JX5nAo247cVedzozakSHOpQx
         fKyf5w2bnEl2UPyoeaQ5deUNHtiV8Pv8GmJqMlKOPeg7SHQimHBk1aUrKyAzosuJOc9K
         Fek4aWOfMT/VwG8lbgwmSwMSic4DHYjch867eIRaHTHnjU+z3gmbykth1GmZW0p1N0GG
         GZ0A==
X-Forwarded-Encrypted: i=1; AL+hErFPQxs/BW70K4DeOP8M2DdPKDgZJ7+nXrjrOc2adfPcSNq0alXrtmMXU5orSLhnBQSNPhgr+KhruDua@vger.kernel.org
X-Gm-Message-State: APuU4Z8wsEeWbzESjcNXe0O48qR3xZu7pWEhWImuEUwCY16OdrfzXqDv
	maidrN7nCCMWleOE2sA/siYzMdarikxLhY7T7WHFbzo++kHU84xsL/7ACupbZARGX2s=
X-Gm-Gg: AZFdTZcMkDJIuXPM00CuKKsjYiI351VfdgkYcxjX5qrcioR+OElbHBY6oN9/f++y1WL
	v08Bi8FE8ULpt4qO9SuazEATHNWw3FMh+62pK2PDAXrjePrVS+mAQlE7OMsP28mjNoJF2pPbrwO
	FfmkPba/7fXcSz967FM/9uzV3h5VBmQxHQ5otdJ0TpS3QLUcyVzFvOdUn2dSet9J3hkEpT7vsv5
	YguIsC19qg47eN6wC35TTssj00OyYhCsOrzk0rqp3ZOQqrhAqrkVju06zivotab569CIfX8K7Vz
	tdMsQhg+dlazhICGGnw5xhx6O/nqhFbpPg+fNWY/9hZmBLI/GfA5qYrUciMiflT9mrkn/Rl0HeT
	6BcRNwm0/BzzsKFbQJltsrMrv2XveNUNRWrmKCeBbR/88dPhNF/IABOd4PhGGpnst/uDEnbau+B
	Ou++ecOQPxp+v6Gh+VsJGEAOE+jIYARGA02IMMwO6x0WQVU/XbM8HlWktC3Ujf7NJwni7Uf9bf8
	YBkSqtsh5NlyCx3RJM5XAL/jszrmGtJjVB4iEPlAxvmG2gXwF2S+dbMvCvuJ2DFc2u8O+kreBAj
	rz1tMvT1qnxcwBJd9EsgQuTVbQgpShGCK4N///eteabL59js/HdWGX7xUxHLNrVnoojNHakRZ47
	+RQ==
X-Received: by 2002:a05:622a:2446:b0:54f:ba12:8496 with SMTP id d75a77b69052e-55d76a4a16amr483659121cf.46.1795893451625;
        Sat, 28 Nov 2026 11:17:31 -0800 (PST)
Received: from Mac.mynetworksettings.com ([2600:4041:5c28:200:a4e3:fb15:aef5:60c7])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-55d7884d01csm238698441cf.21.2026.11.28.11.17.30
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sat, 28 Nov 2026 11:17:31 -0800 (PST)
From: Andrew Stellman <bugs@stellman-greene.com>
To: "D. Wythe" <alibuda@linux.alibaba.com>,
	Dust Li <dust.li@linux.alibaba.com>,
	Sidraya Jayagond <sidraya@linux.ibm.com>,
	Mahanta Jambigi <mjambigi@linux.ibm.com>
Cc: Tony Lu <tonylu@linux.alibaba.com>,
	Wen Gu <guwen@linux.alibaba.com>,
	"David S. Miller" <davem@davemloft.net>,
	Eric Dumazet <edumazet@kernel.org>,
	Jakub Kicinski <kuba@kernel.org>,
	Paolo Abeni <pabeni@redhat.com>,
	Simon Horman <horms@kernel.org>,
	Willem de Bruijn <willemb@google.com>,
	linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	netdev@vger.kernel.org
Subject: [PATCH net] net/smc: cap ADD LINK v2 rkeys to the receive limit
Date: Sat, 28 Nov 2026 14:17:30 -0500
Message-ID: <20261128191730.30196-1-bugs@stellman-greene.com>
X-Mailer: git-send-email 2.53.0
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

From: Andrew Stellman <astellman@stellman-greene.com>

smc_llc_fill_ext_v2() writes one 16-byte rkey entry per connection in
the link group into the 8192-byte SMC-Rv2 work-request buffer. The
count is lgr->conns_num and has no upper bound. After the headers there
is room for 507 entries, so a count of 508 writes eight bytes past the
buffer.

smc_conn_create() checks max_conns and the rtoken bitmap only for the
server role, and smc_rtoken_add() reuses an rtoken slot when the peer
repeats an RMB rkey and address, so a client link group isn't limited
to 255 connections. I didn't run a case where a peer brought a link
group to 508 connections.

Cap the count at SMC_LLC_RKEYS_PER_MSG_V2 (255), the limit that
smc_llc_save_add_link_rkeys() applies on receive. This changes existing
behaviour: in a group with more than 255 connections, ADD LINK now
carries only the first 255 rkeys, and later connections get no rkey on
the new link.

Tested on mainline (7.4.0-rc4) in arm64 QEMU with KASAN and SoftRoCE.
A test-only change forced a count of 508 and reused one RMB for the
extra entries, and KASAN reported an 8-byte out-of-bounds write. With
this patch there was no report, and reverting only the cap brought it
back. A two-connection SMC-R run with only this patch applied gave no
KASAN report.

The issue was found by Claude Opus 5 running Quality Playbook, an
LLM-driven code review tool:
https://github.com/andrewstellman/quality-playbook
The fix was drafted with OpenAI GPT-6 (Codex) and this changelog with
Claude Opus 5.5, and both were reviewed by me.

Fixes: b4ba4652b3f8 ("net/smc: extend LLC layer for SMC-Rv2")
Signed-off-by: Andrew Stellman <astellman@stellman-greene.com>
---
A reproducer is available on request.

 net/smc/smc_llc.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/net/smc/smc_llc.c b/net/smc/smc_llc.c
index c9ccd8480369ca..9f6ba5f75b8f2b 100644
--- a/net/smc/smc_llc.c
+++ b/net/smc/smc_llc.c
@@ -638,7 +638,8 @@ static int smc_llc_fill_ext_v2(struct smc_llc_msg_add_link_v2_ext *ext,
 	prim_lnk_idx = link->link_idx;
 	lnk_idx = link_new->link_idx;
 	down_write(&lgr->rmbs_lock);
-	ext->num_rkeys = lgr->conns_num;
+	ext->num_rkeys = min_t(unsigned int, lgr->conns_num,
+			       SMC_LLC_RKEYS_PER_MSG_V2);
 	if (!ext->num_rkeys)
 		goto out;
 	buf_pos = smc_llc_get_first_rmb(lgr, &buf_lst);
-- 
2.53.0

