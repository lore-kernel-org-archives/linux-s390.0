Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798786344;
	b=o7nukcL38KTmLm1SNDRLhjBWGggb+iM2xvxWd2TNX6ZE+nsem8pOK3eZldR+QPoXSjKb
	 t70gcw1X1+2dMWTYGUa+YpP53NUZRpyQlXmhSTRDIUQnepgdafAXVh2CJCY0y4pFSdkId
	 TeA+V8YVK1iSEgBwvWNIiYR62XdS6yu8JKpdFfSogorXFUuKltcUgiWEgBMiaQqB+pQgi
	 Fbtbct6EBa5rRtiHYigL03s4uf4dQzEbN4Wjs4OEkg0n6kblmveAm3/4bluNg754oFXD+
	 EWxyGK0YCZmyN59KPCvzDi7c5nKFBFRyG93jVYcPMmYIAzhTV/OjT64YWs4hBAJ0Wcw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798786344;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=QvTBznTFjrU09pjty6Bbbg9wrWNNsDnq6gJBqLRXig0=;
	b=KfVQC+HEvbtqcFPEio3S+DUwJE2DHglPhU/1n4rlUaQFBhcaeGHF9oT7TlcBSYlZaGvc
	 snses4eiQAzh0vdFiFXgz9DBzP/TNR4MzNScz0RPv8pAv93X36zkJ6urkOQcMvwf43Zbp
	 fOdlRV/WCj/K5CTmRKRKoOhun/9vN0QKzWl4j06wDkAkVnbWyNyZmY1fxZQtzQpqumuFW
	 DdSYi+P4stRuspBBTbwhWIOlv6zjSSuPVXj7Hw+LqVZDtWeYwIiRVoBVI+2fMxQA/3r5s
	 eUA82Va/QH1lPLP/iI999QP51Vk4nM60rGwjvwaDzrdHs9n9W98BdKLYiT0t/KAlXWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iY+zC8gr;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96299606A683
	for <linux-s390@vger.kernel.org>; Fri,  1 Jan 2027 06:52:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96299606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iY+zC8gr
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f720af013eso56213785ad.2
        for <linux-s390@vger.kernel.org>; Thu, 31 Dec 2026 22:52:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798786343; x=1799391143; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=QvTBznTFjrU09pjty6Bbbg9wrWNNsDnq6gJBqLRXig0=;
        b=iY+zC8grIeosrsTn/jublQbWLhzwr6JqfoV7nZJz+3KuKU113DZeYlyZsWYsmyLywI
         190LIaavxOQ8HjpC/z26rN3zoP4oe9QknW8281BSGSh2k1xDkazagEtAxMFQAb7VR5/w
         OR8wv/YUGbz4moRhhubZVbacDfq0vGsVtSV7bwyXgkoHYGZUZIzFaiWDU/ywVHCizmBq
         ymfGMDzPdUSE9v6/lbu+9uECdll5HBxpDC9USQuq150Oomr/9CLVqdSOCIMbsL9MN3B6
         QIOHATvgW4D3iJ+4v4ygpb5vL7oANqUbVD1bxLW5scXdOe1/jDjKmK9/DsdsbE+FEOhU
         KmUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798786343; x=1799391143;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=QvTBznTFjrU09pjty6Bbbg9wrWNNsDnq6gJBqLRXig0=;
        b=zTiJQIRA+IrB1HLdBvnmQPibKJJPuR9g+ikz/Kd8CqFlD7NLq+3zkFdWdhd43EgouP
         3rorsjyX5mIHrhxHPALoia4FpdAJIhM3lPUFXIROwGTINvAzjN+JSzqooW94naNS6VWk
         8Qfv1KuVbyXutImtSDv28qv79sAYH2JVMRd6ff2gSZqIhNzj1XASNTPm08YA1XZAt5AN
         iXNUYtj/uLV6sAo0VXn09f6FolrwwCu5d3e25GOL6yYUXdyZTnDOVqe0VW5udaV8vN+K
         whJGBh4Xik7INCLuMzl569e8z8rjF/o84dZ9G2nzrUjKIAbkTDvJS9Y3K8eEMPyrfGgV
         vSTQ==
X-Forwarded-Encrypted: i=1; AL+hErHwTjCgHVvhtN5IJXYN1zpeHuT1QkT5PSvfweXhVE/IrR1o//lFH4cN+tqZLA3AgYJ+ub0WL0JixpBe@vger.kernel.org
X-Gm-Message-State: AB4q+uHzoFiPtTebOfitI9CmtV+isbVOMitcYGcLLrngBpaYrj3+fwGs
	xRPZlPM4QyZX5phu7JA/yIkMjZHMG9QFJHH6L+i4QpZwKsGYCaAnx8yu
X-Gm-Gg: AZFdTZcBPyR3brcXA/t186jdRv4kkrL6CX+JkyTmx2o8sYWUz5tXGXPivmF+qUTm8gr
	YqwSgLJ7XmWNSR5bmxRoGwv36gAs87U0U/Dr0jH6kPsOExkvRHJxHddKpMf+jBFx07OvDgaoAOx
	Cs45twRSa3TfLdfObXPi5rUh9im47+W2XWHeeatpLfP3Zb0LN4u48sUNyJT7Ay9Y7G8YPz7ihpQ
	bQWMooYbRosFHHeQ+4pVUiNGN4RN1uQ1UTq+KzGMb+EqDG1oOxEcRnOxhJA+2VbUV9q6u+s9e6F
	SjRhWV2G1o0rLnScijun0AbuJM7WCly753LkMOkbQrAfNcOMTZI2EfigE8lu4/SRr6kAu4tEtI4
	byuahlQtLsl1L4ZfAfOUcVcKUrNTuy+k3RU6kV+MZKgrVbPN0my2Iqu/sGL6Im5sO6Rf5e81Tml
	cBjM0KxeLjXXCKGlKK1zQfFI2oFvLx82yB/6mUZiOlMaKWFxio+rLe+cyrDGiIETtbKT/oZ5Sys
	s+xk9H50FR7riV9hHllwY1yGVCxSU0nn2hZQ0xO2E+ALc6pNMhZBy4qLOyQCPVlWOeu5D7WaRzd
	fRyLLIdGqltGJqYuzmhU+6/P74NSGnAi1dirahJJWKx5FjauFAk7wchyaw==
X-Received: by 2002:a17:903:94b:b0:2f0:a904:dd15 with SMTP id d9443c01a7336-2f77210e90dmr226225865ad.24.1798786342726;
        Thu, 31 Dec 2026 22:52:22 -0800 (PST)
Received: from ht3t-LOQ-15IRX10.. ([103.67.51.144])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f246287a43sm28532427b3a.43.2026.12.31.22.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 22:52:22 -0800 (PST)
From: Zay Yar Htet <zayy4699@gmail.com>
To: netdev@vger.kernel.org,
	alibuda@linux.alibaba.com,
	dust.li@linux.alibaba.com,
	sidraya@linux.ibm.com,
	mjambigi@linux.ibm.com
Cc: linux-rdma@vger.kernel.org,
	linux-s390@vger.kernel.org,
	tonylu@linux.alibaba.com,
	guwen@linux.alibaba.com,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	gregkh@linuxfoundation.org
Subject: [PATCH net] net/smc: fix NULL dereference during DELETE_LINK handling
Date: Fri,  1 Jan 2027 13:22:11 +0630
Message-ID: <20270101065211.22132-1-zayy4699@gmail.com>
X-Mailer: git-send-email 2.43.0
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

A peer can send a DELETE_LINK request over the SMC-R link selected for
removal. smc_llc_process_srv_delete_link() gets the receiving link from
qentry->link and independently selects the deletion target by link ID.
Both pointers can refer to the same struct smc_link.

When smcr_link_clear() drops the final reference, __smcr_link_clear()
zeros the link, including its lgr pointer. If the group still has a
connection and one usable link, the handler transitions to SINGLE and
starts local ADD_LINK recovery through the original receiving link.
smc_llc_add_link_local() then dereferences link->lgr while initializing
the LLC header, causing a NULL pointer dereference.

After clearing the target, select a usable link from the group for the
recovery request. This avoids reusing the cleared receiving link and
preserves ADD_LINK recovery over the surviving path.

An unmodified, KASAN-enabled Linux 7.3.9 target panicked during a two-VM
SMC-Rv2/RXE test when an instrumented peer sent the crafted same-link
DELETE_LINK request. With this fix, the target survived the same request,
returned to SINGLE, and retained its connection. Normal link operations
and connection teardown were also tested without KASAN reports. The
crafted request required the instrumented peer; a stock peer was not
shown to generate it.

Fixes: 4dadd151b265 ("net/smc: enqueue local LLC messages")
Cc: stable@vger.kernel.org
Signed-off-by: Zay Yar Htet <zayy4699@gmail.com>
Reviewed-by: Dust Li <dust.li@linux.alibaba.com>
---
 net/smc/smc_llc.c | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/net/smc/smc_llc.c b/net/smc/smc_llc.c
index c9ccd84..741d663 100644
--- a/net/smc/smc_llc.c
+++ b/net/smc/smc_llc.c
@@ -1698,7 +1698,7 @@ void smc_llc_send_link_delete_all(struct smc_link_group *lgr, bool ord, u32 rsn)
 static void smc_llc_process_srv_delete_link(struct smc_link_group *lgr)
 {
 	struct smc_llc_msg_del_link *del_llc;
-	struct smc_link *lnk, *lnk_del;
+	struct smc_link *lnk, *lnk_del, *link;
 	struct smc_llc_qentry *qentry;
 	int active_links;
 	int i;
@@ -1755,8 +1755,10 @@ static void smc_llc_process_srv_delete_link(struct smc_link_group *lgr)
 	}
 
 	if (lgr->type == SMC_LGR_SINGLE && !list_empty(&lgr->list)) {
-		/* trigger setup of asymm alt link */
-		smc_llc_add_link_local(lnk);
+		/* trigger setup of asymm alt link over a surviving link */
+		link = smc_llc_usable_link(lgr);
+		if (link)
+			smc_llc_add_link_local(link);
 	}
 out:
 	up_write(&lgr->llc_conf_mutex);
-- 
2.43.0

